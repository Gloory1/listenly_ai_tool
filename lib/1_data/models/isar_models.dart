import 'dart:convert';

import 'package:isar/isar.dart';
import '../../2_domain/entities/app_config.dart' as entity;
import '../../2_domain/entities/draft.dart' as entity;
import '../../2_domain/entities/draft.dart';
import '../../2_domain/entities/upload_log.dart' as entity;

part 'isar_models.g.dart';

@Collection()
class IsarAppConfig {
  Id id = Isar.autoIncrement;
  String? vertexAiCredentialsJson;
  String? gcpProjectId;
  String? gcpRegion;
  String? supabaseUrl;
  String? supabaseAnonKey;
  String? selectedLlmModel;
  String? selectedTtsModel;

  int? lastLanguageId;
  int? lastLevelId;
  int? lastGenreId;
  String? lastLessonType;
  int? lastSpeakerCount;
  List<String>? lastSpeakerNames;
  List<String>? lastSpeakerVoices;
  String? lastAudioFormat;
  String? lastGlobalEmotion;
  int? lastWordCount;
  String? lastContext;
  bool? lastIsManualMode;

  entity.AppConfig toEntity() {
    return entity.AppConfig(
      id: id,
      vertexAiCredentialsJson: vertexAiCredentialsJson,
      gcpProjectId: gcpProjectId,
      gcpRegion: gcpRegion,
      supabaseUrl: supabaseUrl,
      supabaseAnonKey: supabaseAnonKey,
      selectedLlmModel: selectedLlmModel,
      selectedTtsModel: selectedTtsModel,
      lastLanguageId: lastLanguageId,
      lastLevelId: lastLevelId,
      lastGenreId: lastGenreId,
      lastLessonType: lastLessonType,
      lastSpeakerCount: lastSpeakerCount,
      lastSpeakerNames: lastSpeakerNames,
      lastSpeakerVoices: lastSpeakerVoices,
      lastAudioFormat: lastAudioFormat,
      lastGlobalEmotion: lastGlobalEmotion,
      lastWordCount: lastWordCount,
      lastContext: lastContext,
      lastIsManualMode: lastIsManualMode,
    );
  }

  static IsarAppConfig fromEntity(entity.AppConfig config) {
    return IsarAppConfig()
      ..id = config.id
      ..vertexAiCredentialsJson = config.vertexAiCredentialsJson
      ..gcpProjectId = config.gcpProjectId
      ..gcpRegion = config.gcpRegion
      ..supabaseUrl = config.supabaseUrl
      ..supabaseAnonKey = config.supabaseAnonKey
      ..selectedLlmModel = config.selectedLlmModel
      ..selectedTtsModel = config.selectedTtsModel
      ..lastLanguageId = config.lastLanguageId
      ..lastLevelId = config.lastLevelId
      ..lastGenreId = config.lastGenreId
      ..lastLessonType = config.lastLessonType
      ..lastSpeakerCount = config.lastSpeakerCount
      ..lastSpeakerNames = config.lastSpeakerNames
      ..lastSpeakerVoices = config.lastSpeakerVoices
      ..lastAudioFormat = config.lastAudioFormat
      ..lastGlobalEmotion = config.lastGlobalEmotion
      ..lastWordCount = config.lastWordCount
      ..lastContext = config.lastContext
      ..lastIsManualMode = config.lastIsManualMode;
  }
}

@Embedded()
class IsarDialogueLine {
  String? id;
  String? characterName;
  String? text;
  String? emotionModifier;

  entity.DialogueLine toEntity() {
    return entity.DialogueLine(
      id: id,
      characterName: characterName,
      text: text,
      emotionModifier: emotionModifier,
    );
  }

  static IsarDialogueLine fromEntity(entity.DialogueLine line) {
    return IsarDialogueLine()
      ..id = line.id
      ..characterName = line.characterName
      ..text = line.text
      ..emotionModifier = line.emotionModifier;
  }
}

@Collection()
class IsarDraft {
  Id id = Isar.autoIncrement;
  late String title;
  late String targetLanguage;
  late String targetLanguageCode;
  late String difficultyLevel;
  late String genre;
  late String lessonType;
  late String scenarioContext;
  late List<String> speakerNames;
  late List<String> speakerVoices;
  late List<IsarDialogueLine> script;
  String? srtContent;
  String? localWavPath;
  DateTime? createdAt;

  @Index()
  @Enumerated(EnumType.name)
  late entity.DraftStatus status;

  double uploadProgress = 0.0;
  String? error;

  // Isar doesn't support Map directly, so we use a JSON string
  String? cachedTranslationsJson;

  entity.Draft toEntity() {
    Map<String, String>? cachedMap;
    if (cachedTranslationsJson != null) {
      try {
        final decoded = jsonDecode(cachedTranslationsJson!);
        cachedMap = (decoded as Map).map((k, v) => MapEntry(k.toString(), v.toString()));
      } catch (_) {}
    }

    return entity.Draft(
      id: id,
      title: title,
      targetLanguage: targetLanguage,
      targetLanguageCode: targetLanguageCode,
      difficultyLevel: difficultyLevel,
      genre: genre,
      lessonType: lessonType,
      scenarioContext: scenarioContext,
      speakerNames: speakerNames,
      speakerVoices: speakerVoices,
      script: script.map((e) => e.toEntity()).toList(),
      srtContent: srtContent,
      localWavPath: localWavPath,
      createdAt: createdAt,
      status: status,
      uploadProgress: uploadProgress,
      error: error,
      cachedTranslations: cachedMap,
    );
  }

  static IsarDraft fromEntity(entity.Draft draft) {
    String? jsonStr;
    if (draft.cachedTranslations != null) {
      jsonStr = jsonEncode(draft.cachedTranslations);
    }

    return IsarDraft()
      ..id = draft.id == 0 ? Isar.autoIncrement : draft.id
      ..title = draft.title
      ..targetLanguage = draft.targetLanguage
      ..targetLanguageCode = draft.targetLanguageCode
      ..difficultyLevel = draft.difficultyLevel
      ..genre = draft.genre
      ..lessonType = draft.lessonType
      ..scenarioContext = draft.scenarioContext
      ..speakerNames = draft.speakerNames
      ..speakerVoices = draft.speakerVoices
      ..script = draft.script.map((e) => IsarDialogueLine.fromEntity(e)).toList()
      ..srtContent = draft.srtContent
      ..localWavPath = draft.localWavPath
      ..createdAt = draft.createdAt
      ..status = draft.status
      ..uploadProgress = draft.uploadProgress
      ..error = draft.error
      ..cachedTranslationsJson = jsonStr;
  }
}

@Collection()
class IsarUploadLog {
  Id id = Isar.autoIncrement;
  
  String? lessonTitle;
  int? localDraftId;
  int? supabaseLessonId;
  
  String? status; // Store as string to avoid enum issues
  
  DateTime? timestamp;
  String? message;
  double? progress;

  entity.UploadLog toEntity() {
    return entity.UploadLog(
      id: id.toString(),
      lessonTitle: lessonTitle ?? 'Unknown',
      localDraftId: localDraftId ?? 0,
      supabaseLessonId: supabaseLessonId,
      timestamp: timestamp ?? DateTime.now(),
      status: entity.UploadLogStatus.values.firstWhere(
        (e) => e.name == status,
        orElse: () => entity.UploadLogStatus.ongoing,
      ),
      message: message,
      progress: progress ?? 0.0,
    );
  }

  static IsarUploadLog fromEntity(entity.UploadLog log) {
    return IsarUploadLog()
      ..id = int.tryParse(log.id) ?? Isar.autoIncrement
      ..lessonTitle = log.lessonTitle
      ..localDraftId = log.localDraftId
      ..supabaseLessonId = log.supabaseLessonId
      ..status = log.status.name
      ..timestamp = log.timestamp
      ..message = log.message
      ..progress = log.progress;
  }
}
