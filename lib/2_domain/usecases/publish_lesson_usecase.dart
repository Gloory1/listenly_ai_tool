import 'dart:convert';
import 'package:dio/dio.dart';
import '../../core/utils/audio_processor.dart';
import '../../core/utils/srt_stripper.dart';
import '../../2_domain/entities/app_metadata.dart';
import '../../2_domain/entities/lesson_config.dart';
import '../../2_domain/entities/translated_content.dart';
import '../../2_domain/repositories/llm_repository.dart';
import '../../2_domain/repositories/config_repository.dart';
import '../../1_data/sources/supabase_storage_source.dart';
import '../../core/network/api_client.dart';

/// Orchestrates the full background publish pipeline.
class PublishLessonUseCase {
  final LlmRepository _llmRepository;
  final ConfigRepository _configRepository;
  final SupabaseStorageSource _storageSource;
  final ApiClient _apiClient;

  // Updated Bucket Name
  static const String _audioBucket = 'Listenly_AudioAiTool';
  static const String _srtBucket = 'Listenly_AudioAiTool';

  PublishLessonUseCase({
    required LlmRepository llmRepository,
    required ConfigRepository configRepository,
    required SupabaseStorageSource storageSource,
    required ApiClient apiClient,
  })  : _llmRepository = llmRepository,
        _configRepository = configRepository,
        _storageSource = storageSource,
        _apiClient = apiClient;

  /// Fetches the next lesson ID from the custom Supabase RPC.
  Future<int> _getNextLessonId(String anonKey) async {
    final response = await _apiClient.instance.post(
      '/rest/v1/rpc/get_next_lesson_id', // Target public schema via standard PostgREST route
      options: _buildRpcOptions(anonKey),
    );
    return response.data['next_lesson_id'] as int;
  }

  /// Runs the full publish pipeline.
  /// Returns the supabase lesson ID.
  Future<int> call({
    required AudioProcessingResult audioResult,
    required LessonConfig lessonConfig,
    required String title,
    String subtitle = '', // Added optional subtitle parameter
    required List<AppLanguage> displayLanguages,
    Map<String, String>? cachedTranslations,
    void Function(String langCode, String translatedSrt)?
        onTranslationGenerated,
    void Function(String stage, {int? completed, int? total})? onProgress,
  }) async {
    final appConfig = await _configRepository.getConfig();
    final anonKey = appConfig.supabaseAnonKey ?? '';

    // ── Get the Next Real Lesson ID from DB ─────────────────────────────────
    onProgress?.call('Reserving lesson ID...');
    final nextId = await _getNextLessonId(anonKey);

    // ── Build Structured Path ───────────────────────────────────────────────
    final langDir = lessonConfig.targetLanguage.replaceAll(' ', '_');
    final basePath = '$langDir/$nextId';

    // ── Stage 1: Strip speaker names → clean SRT ─────────────────────────────
    onProgress?.call('Preparing subtitles...');
    final cleanSrt = SrtStripper.strip(audioResult.srtContent);

    // ── Stage 2: Translate clean SRT for each display language ────────────────
    final targetDisplayLanguages = displayLanguages
        .where((lang) =>
            lang.code.toLowerCase() !=
            lessonConfig.targetLanguageCode.toLowerCase())
        .toList();

    onProgress?.call('Translating subtitles...',
        completed: 0, total: targetDisplayLanguages.length);
    final Map<AppLanguage, TranslatedContent> translations = {};

    for (int i = 0; i < targetDisplayLanguages.length; i++) {
      final lang = targetDisplayLanguages[i];

      // Check cache first
      if (cachedTranslations != null &&
          cachedTranslations.containsKey(lang.code)) {
        try {
          final cached = TranslatedContent.fromJson(
            Map<String, dynamic>.from(
                jsonDecode(cachedTranslations[lang.code]!)),
          );
          translations[lang] = cached;
          onProgress?.call('Using cached: ${lang.name}',
              completed: i + 1, total: targetDisplayLanguages.length);
          continue;
        } catch (_) {
          // Fallback to re-translation if cache is invalid/old format
        }
      }

      final translated = await _llmRepository.translateLessonContent(
        originalTitle: title,
        originalSubtitle: subtitle,
        cleanSrtContent: cleanSrt,
        targetLanguageName: lang.name,
      );
      translations[lang] = translated;
      onTranslationGenerated?.call(
          lang.code, jsonEncode(translated.toJson()));
      onProgress?.call('Translated: ${lang.name}',
          completed: i + 1, total: targetDisplayLanguages.length);
    }

    // ── Stage 3: Upload Audio ────────────────────────────────────────────────
    onProgress?.call('Uploading audio...');
    final audioExt = lessonConfig.audioFormat;
    final wavUrl = await _storageSource.uploadBytes(
      bytes: audioResult.finalWav,
      bucket: _audioBucket,
      objectPath: '$basePath/lesson.$audioExt',
      contentType: audioExt == 'mp3' ? 'audio/mpeg' : 'audio/wav',
      appConfig: appConfig,
    );

    // ── Stage 4: Upload SRT files ─────────────────────────────────────────────
    onProgress?.call('Uploading subtitles...');
    final cleanSrtUrl = await _storageSource.uploadText(
      text: cleanSrt,
      bucket: _srtBucket,
      objectPath: '$basePath/base.srt',
      appConfig: appConfig,
      contentType: 'text/plain',
    );

    final List<Map<String, String>> translationPayloads = [];
    final List<Map<String, String>> srtFilePayloads = [
      {
        'language_code': lessonConfig.targetLanguageCode,
        'srt_file_url': cleanSrtUrl,
      }
    ];

    for (final entry in translations.entries) {
      final srtUrl = await _storageSource.uploadText(
        text: entry.value.srt,
        bucket: _srtBucket,
        objectPath: '$basePath/${entry.key.code}.srt',
        appConfig: appConfig,
        contentType: 'text/plain',
      );

      translationPayloads.add({
        'language_code': entry.key.code,
        'translated_title': entry.value.title,
        'translated_subtitle': entry.value.subtitle,
      });

      srtFilePayloads.add({
        'language_code': entry.key.code,
        'srt_file_url': srtUrl,
      });
    }

    // ── Stage 5: Assemble payload + call create_full_lesson RPC ───────────────
    onProgress?.call('Publishing to database...');
    final payload = {
      'p_lesson_data': {
        'lesson_type': lessonConfig.lessonType,
        'title': title,
        'subtitle': subtitle,
        'level_label': lessonConfig.difficultyLevel,
        'target_lang_code': lessonConfig.targetLanguageCode,
        'genre_name': lessonConfig.genre,
        'scenario_type': lessonConfig.genre,
        'speaker_one_name':
            lessonConfig.speakerNames.isNotEmpty ? lessonConfig.speakerNames[0] : '',
        'speaker_two_name':
            lessonConfig.speakerNames.length > 1 ? lessonConfig.speakerNames[1] : '',
        'audio_file_url': wavUrl,
      },
      'p_translations': translationPayloads,
      'p_srt_files': srtFilePayloads,
    };

    await _apiClient.instance.post(
      '/rest/v1/rpc/create_full_lesson',
      data: payload,
      options: _buildRpcOptions(appConfig.supabaseAnonKey ?? ''),
    );

    onProgress?.call('Published successfully!');
    return nextId;
  }

  Options _buildRpcOptions(String anonKey) {
    return Options(headers: {
      'apikey': anonKey,
      'Authorization': 'Bearer $anonKey',
      'Content-Type': 'application/json',
      'Prefer': 'return=minimal',
    });
  }
}
