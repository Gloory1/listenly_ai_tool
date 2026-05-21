class AppConfig {
  final int id;
  final String? vertexAiCredentialsJson;
  final String? gcpProjectId;
  final String? gcpRegion;
  final String? supabaseUrl;
  final String? supabaseAnonKey;
  final String? selectedLlmModel;
  final String? selectedTtsModel;

  // Persistence for Lesson Creation
  final int? lastLanguageId;
  final int? lastLevelId;
  final int? lastGenreId;
  final String? lastLessonType;
  final int? lastSpeakerCount;
  final List<String>? lastSpeakerNames;
  final List<String>? lastSpeakerVoices;
  final String? lastAudioFormat;
  final String? lastGlobalEmotion;
  final int? lastWordCount;
  final String? lastContext;
  final bool? lastIsManualMode;

  AppConfig({
    required this.id,
    this.vertexAiCredentialsJson,
    this.gcpProjectId,
    this.gcpRegion,
    this.supabaseUrl,
    this.supabaseAnonKey,
    this.selectedLlmModel,
    this.selectedTtsModel,
    this.lastLanguageId,
    this.lastLevelId,
    this.lastGenreId,
    this.lastLessonType,
    this.lastSpeakerCount,
    this.lastSpeakerNames,
    this.lastSpeakerVoices,
    this.lastAudioFormat,
    this.lastGlobalEmotion,
    this.lastWordCount,
    this.lastContext,
    this.lastIsManualMode,
  });

  AppConfig copyWith({
    int? id,
    String? vertexAiCredentialsJson,
    String? gcpProjectId,
    String? gcpRegion,
    String? supabaseUrl,
    String? supabaseAnonKey,
    String? selectedLlmModel,
    String? selectedTtsModel,
    int? lastLanguageId,
    int? lastLevelId,
    int? lastGenreId,
    String? lastLessonType,
    int? lastSpeakerCount,
    List<String>? lastSpeakerNames,
    List<String>? lastSpeakerVoices,
    String? lastAudioFormat,
    String? lastGlobalEmotion,
    int? lastWordCount,
    String? lastContext,
    bool? lastIsManualMode,
  }) {
    return AppConfig(
      id: id ?? this.id,
      vertexAiCredentialsJson: vertexAiCredentialsJson ?? this.vertexAiCredentialsJson,
      gcpProjectId: gcpProjectId ?? this.gcpProjectId,
      gcpRegion: gcpRegion ?? this.gcpRegion,
      supabaseUrl: supabaseUrl ?? this.supabaseUrl,
      supabaseAnonKey: supabaseAnonKey ?? this.supabaseAnonKey,
      selectedLlmModel: selectedLlmModel ?? this.selectedLlmModel,
      selectedTtsModel: selectedTtsModel ?? this.selectedTtsModel,
      lastLanguageId: lastLanguageId ?? this.lastLanguageId,
      lastLevelId: lastLevelId ?? this.lastLevelId,
      lastGenreId: lastGenreId ?? this.lastGenreId,
      lastLessonType: lastLessonType ?? this.lastLessonType,
      lastSpeakerCount: lastSpeakerCount ?? this.lastSpeakerCount,
      lastSpeakerNames: lastSpeakerNames ?? this.lastSpeakerNames,
      lastSpeakerVoices: lastSpeakerVoices ?? this.lastSpeakerVoices,
      lastAudioFormat: lastAudioFormat ?? this.lastAudioFormat,
      lastGlobalEmotion: lastGlobalEmotion ?? this.lastGlobalEmotion,
      lastWordCount: lastWordCount ?? this.lastWordCount,
      lastContext: lastContext ?? this.lastContext,
      lastIsManualMode: lastIsManualMode ?? this.lastIsManualMode,
    );
  }
}
