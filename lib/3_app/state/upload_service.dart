import 'dart:io';
import 'package:isar/isar.dart';
import 'package:listenly_ai_tool/3_app/state/script_signals.dart';
import 'package:path_provider/path_provider.dart';
import 'package:signals_flutter/signals_flutter.dart';
import '../../2_domain/entities/draft.dart';
import '../../2_domain/entities/lesson_config.dart';
import '../../2_domain/entities/upload_log.dart';
import '../../2_domain/repositories/draft_repository.dart';
import '../../2_domain/usecases/publish_lesson_usecase.dart';
import '../../2_domain/usecases/synthesize_audio_usecase.dart';
import '../../1_data/sources/isar_service.dart';
import '../../1_data/models/isar_models.dart';
import '../../core/di/service_locator.dart';
import '../../core/error/error_handler.dart';
import '../../core/utils/audio_processor.dart';
import 'metadata_signals.dart';
import 'dashboard_signals.dart';

class UploadService {
  final _draftRepository = sl<DraftRepository>();
  final _publishUseCase = sl<PublishLessonUseCase>();
  final _synthesizeAudioUseCase = sl<SynthesizeAudioUseCase>();
  final _isarService = sl<IsarService>();

  // Reactive signals for real-time progress tracking
  final uploadProgress = mapSignal<int, double>({});
  final uploadStatus = mapSignal<int, DraftStatus>({});
  final uploadErrors = mapSignal<int, String?>({});
  
  // Log history
  final logs = listSignal<UploadLog>([]);

  UploadService() {
    _loadLogs();
  }

  Future<void> _loadLogs() async {
    final results = await _isarService.instance.isarUploadLogs
        .where()
        .sortByTimestampDesc()
        .findAll();
    logs.value = results.map((e) => e.toEntity()).toList();
  }

  Future<void> _addLog(Draft draft, UploadLogStatus status, {String? message, double progress = 0.0, int? supabaseId}) async {
    final log = UploadLog(
      id: '0', // Auto-increment
      lessonTitle: draft.title,
      localDraftId: draft.id,
      supabaseLessonId: supabaseId,
      timestamp: DateTime.now(),
      status: status,
      message: message,
      progress: progress,
    );
    
    final isarLog = IsarUploadLog.fromEntity(log);
    await _isarService.instance.writeTxn(() => _isarService.instance.isarUploadLogs.put(isarLog));
    await _loadLogs();
  }

  Future<void> addGeneralLog({required String title, required String message, UploadLogStatus status = UploadLogStatus.ongoing}) async {
     final log = UploadLog(
      id: '0',
      lessonTitle: title,
      localDraftId: 0,
      timestamp: DateTime.now(),
      status: status,
      message: message,
    );
    final isarLog = IsarUploadLog.fromEntity(log);
    await _isarService.instance.writeTxn(() => _isarService.instance.isarUploadLogs.put(isarLog));
    await _loadLogs();
  }

  Future<void> clearLogs() async {
    await _isarService.instance.writeTxn(() => _isarService.instance.isarUploadLogs.clear());
    logs.value = [];
  }

  /// Handles audio generation and optional publishing in the background
  Future<void> startBackgroundGeneration(Draft draft, {bool publishAfter = false}) async {
    if (uploadStatus.containsKey(draft.id) && 
        uploadStatus[draft.id] == DraftStatus.uploading) {
      return;
    }

    uploadStatus[draft.id] = DraftStatus.uploading;
    uploadProgress[draft.id] = 0.01;
    uploadErrors[draft.id] = null;
    await _addLog(draft, UploadLogStatus.ongoing, message: 'Starting background audio generation...');

    try {
      // 1. Synthesize Audio
      final lessonConfig = _mapToLessonConfig(draft);
      final segments = await _synthesizeAudioUseCase(
        lines: draft.script,
        config: lessonConfig,
        onLineCompleted: (completed, total) {
          final p = (completed / total) * 0.4;
          uploadProgress[draft.id] = p;
        },
      );

      // 2. Stitch Audio
      await _addLog(draft, UploadLogStatus.ongoing, message: 'Stitching audio segments...', progress: 0.4);
      final audioResult = await AudioProcessor.stitchAndCalculate(
        segments,
        _synthesizeAudioUseCase.sampleRate,
        _synthesizeAudioUseCase.bitDepth,
        _synthesizeAudioUseCase.channels,
      );

      // 3. Save audio locally
      final docDir = await getApplicationDocumentsDirectory();
      final draftDir = Directory('${docDir.path}/drafts');
      if (!await draftDir.exists()) await draftDir.create(recursive: true);
      
      final timestamp = DateTime.now().millisecondsSinceEpoch;
      final ext = lessonConfig.audioFormat;
      final localWavPath = '${draftDir.path}/lesson_$timestamp.$ext';
      await File(localWavPath).writeAsBytes(audioResult.finalWav);

      final updatedDraft = draft.copyWith(
        localWavPath: localWavPath,
        srtContent: audioResult.srtContent,
        status: publishAfter ? DraftStatus.uploading : DraftStatus.audioGenerated,
      );
      await _draftRepository.saveDraft(updatedDraft);
      
      if (!publishAfter) {
        uploadStatus[draft.id] = DraftStatus.audioGenerated;
        await _addLog(draft, UploadLogStatus.success, message: 'Audio generation complete!', progress: 1.0);
        dashboardState.fetchDrafts();
        return;
      }

      // 4. Continue to Upload if requested
      await _executeUpload(updatedDraft, audioResult, lessonConfig);

    } catch (e) {
      _handleError(draft, e);
    }
  }

  Future<void> _executeUpload(Draft draft, AudioProcessingResult audioResult, LessonConfig lessonConfig) async {
    await _addLog(draft, UploadLogStatus.ongoing, message: 'Uploading to Supabase...', progress: 0.5);
    
    final displayLanguages = metadataState.metadata.peek()?.displayLanguages ?? [];
    final currentTranslations = Map<String, String>.from(draft.cachedTranslations ?? {});

    final supabaseId = await _publishUseCase(
      audioResult: audioResult,
      lessonConfig: lessonConfig,
      title: draft.title,
      subtitle: scriptState.subtitle.peek(),
      displayLanguages: displayLanguages,
      cachedTranslations: currentTranslations,
      onTranslationGenerated: (code, srt) async {
        currentTranslations[code] = srt;
        final d = await _draftRepository.getDraft(draft.id);
        if (d != null) {
          await _draftRepository.saveDraft(d.copyWith(cachedTranslations: currentTranslations));
        }
      },
      onProgress: (stage, {completed, total}) {
        if (completed != null && total != null) {
          final p = 0.5 + ((completed / total) * 0.5);
          uploadProgress[draft.id] = p;
        }
      },
    );

    uploadStatus[draft.id] = DraftStatus.uploaded;
    await _draftRepository.saveDraft(draft.copyWith(
      status: DraftStatus.uploaded,
      uploadProgress: 1.0,
    ));
    
    await _addLog(draft, UploadLogStatus.success, message: 'Lesson published successfully!', supabaseId: supabaseId);
    dashboardState.fetchDrafts();
  }

  /// Generates audio and uploads directly in one flow
  Future<void> generateAndUpload(Draft draft) async {
    if (uploadStatus.containsKey(draft.id) && 
        uploadStatus[draft.id] == DraftStatus.uploading) {
      return;
    }

    uploadStatus[draft.id] = DraftStatus.uploading;
    uploadProgress[draft.id] = 0.05;
    uploadErrors[draft.id] = null;
    await _addLog(draft, UploadLogStatus.ongoing, message: 'Starting audio synthesis...');

    try {
      // 1. Synthesize Audio
      final lessonConfig = _mapToLessonConfig(draft);
      final segments = await _synthesizeAudioUseCase(
        lines: draft.script,
        config: lessonConfig,
        onLineCompleted: (completed, total) {
          final p = (completed / total) * 0.4;
          uploadProgress[draft.id] = p;
        },
      );

      // 2. Stitch Audio
      final audioResult = await AudioProcessor.stitchAndCalculate(
        segments,
        _synthesizeAudioUseCase.sampleRate,
        _synthesizeAudioUseCase.bitDepth,
        _synthesizeAudioUseCase.channels,
      );

      // 3. Save audio locally first
      final docDir = await getApplicationDocumentsDirectory();
      final draftDir = Directory('${docDir.path}/drafts');
      if (!await draftDir.exists()) await draftDir.create(recursive: true);
      final timestamp = DateTime.now().millisecondsSinceEpoch;
      final ext = lessonConfig.audioFormat;
      final localWavPath = '${draftDir.path}/lesson_$timestamp.$ext';
      await File(localWavPath).writeAsBytes(audioResult.finalWav);

      final updatedDraft = draft.copyWith(
        localWavPath: localWavPath,
        srtContent: audioResult.srtContent,
        status: DraftStatus.uploading,
      );
      await _draftRepository.saveDraft(updatedDraft);

      // 4. Upload to Cloud
      await _addLog(draft, UploadLogStatus.ongoing, message: 'Uploading to Supabase...', progress: 0.4);
      final displayLanguages = metadataState.metadata.peek()?.displayLanguages ?? [];
      
      final currentTranslations = Map<String, String>.from(draft.cachedTranslations ?? {});

      final supabaseId = await _publishUseCase(
        audioResult: audioResult,
        lessonConfig: lessonConfig,
        title: draft.title,
        subtitle: scriptState.subtitle.peek(),
        displayLanguages: displayLanguages,
        cachedTranslations: currentTranslations,
        onTranslationGenerated: (code, srt) async {
          currentTranslations[code] = srt;
          final d = await _draftRepository.getDraft(draft.id);
          if (d != null) {
            await _draftRepository.saveDraft(d.copyWith(cachedTranslations: currentTranslations));
          }
        },
        onProgress: (stage, {completed, total}) {
          if (completed != null && total != null) {
            final p = 0.4 + ((completed / total) * 0.6);
            uploadProgress[draft.id] = p;
          }
        },
      );

      uploadStatus[draft.id] = DraftStatus.uploaded;
      await _draftRepository.saveDraft(updatedDraft.copyWith(
        status: DraftStatus.uploaded,
        uploadProgress: 1.0,
      ));
      
      await _addLog(draft, UploadLogStatus.success, message: 'Lesson published successfully!', supabaseId: supabaseId);
      dashboardState.fetchDrafts();
    } catch (e) {
      _handleError(draft, e);
    }
  }

  Future<void> startUpload(Draft draft) async {
    if (uploadStatus.containsKey(draft.id) && 
        uploadStatus[draft.id] == DraftStatus.uploading) {
      return;
    }

    uploadStatus[draft.id] = DraftStatus.uploading;
    uploadProgress[draft.id] = 0.0;
    uploadErrors[draft.id] = null;
    await _addLog(draft, UploadLogStatus.ongoing, message: 'Starting cloud upload...');

    // Update DB status
    await _draftRepository.saveDraft(draft.copyWith(
      status: DraftStatus.uploading,
      uploadProgress: 0.0,
      error: null,
    ));
    
    dashboardState.fetchDrafts();

    try {
      final audioFile = File(draft.localWavPath!);
      if (!await audioFile.exists()) {
        throw Exception('Local audio file not found');
      }

      final audioResult = AudioProcessingResult(
        finalWav: await audioFile.readAsBytes(),
        srtContent: draft.srtContent!,
      );

      final lessonConfig = _mapToLessonConfig(draft);
      final displayLanguages = metadataState.metadata.peek()?.displayLanguages ?? [];

      final currentTranslations = Map<String, String>.from(draft.cachedTranslations ?? {});

      final supabaseId = await _publishUseCase(
        audioResult: audioResult,
        lessonConfig: lessonConfig,
        title: draft.title,
        subtitle: scriptState.subtitle.peek(),
        displayLanguages: displayLanguages,
        cachedTranslations: currentTranslations,
        onTranslationGenerated: (code, srt) async {
          currentTranslations[code] = srt;
          final d = await _draftRepository.getDraft(draft.id);
          if (d != null) {
            await _draftRepository.saveDraft(d.copyWith(cachedTranslations: currentTranslations));
          }
        },
        onProgress: (stage, {completed, total}) {
          if (completed != null && total != null) {
            final progress = (completed / total).clamp(0.0, 1.0);
            uploadProgress[draft.id] = progress;
            
            if (completed % 5 == 0 || completed == total) {
               _draftRepository.saveDraft(draft.copyWith(
                uploadProgress: progress,
              ));
            }
          }
        },
      );

      uploadStatus[draft.id] = DraftStatus.uploaded;
      await _draftRepository.saveDraft(draft.copyWith(
        status: DraftStatus.uploaded,
        uploadProgress: 1.0,
      ));
      
      await _addLog(draft, UploadLogStatus.success, message: 'Upload complete!', supabaseId: supabaseId);
      dashboardState.fetchDrafts();
    } catch (e) {
      _handleError(draft, e);
    }
  }

  void _handleError(Draft draft, dynamic e) {
    final errorMsg = ErrorHandler.handle(e).message;
    
    // Update live signals
    uploadStatus[draft.id] = DraftStatus.failed;
    uploadErrors[draft.id] = errorMsg;
    
    // Save to DB
    _draftRepository.saveDraft(draft.copyWith(
      status: DraftStatus.failed,
      error: errorMsg,
    ));
    
    // Add to logs
    _addLog(draft, UploadLogStatus.failed, message: errorMsg);
    
    // Trigger UI refresh
    dashboardState.fetchDrafts();
  }

  LessonConfig _mapToLessonConfig(Draft draft) {
    return LessonConfig(
      targetLanguage: draft.targetLanguage,
      targetLanguageCode: draft.targetLanguageCode,
      difficultyLevel: draft.difficultyLevel,
      genre: draft.genre,
      lessonType: draft.lessonType,
      scenarioContext: draft.scenarioContext,
      speakerNames: draft.speakerNames,
      speakerVoices: draft.speakerVoices,
      audioFormat: draft.localWavPath?.endsWith('mp3') == true ? 'mp3' : 'wav',
    );
  }
}

final uploadService = UploadService();
