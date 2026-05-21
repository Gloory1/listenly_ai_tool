enum DraftStatus {
  all,            // للفلترة فقط
  draft,          // Text only
  audioGenerated, // Audio ready, not uploaded
  uploading,      // Currently uploading
  uploaded,       // Successfully published
  failed,         // Upload failed
}

class Draft {
  final int id;
  final String title;
  final String targetLanguage;
  final String targetLanguageCode;
  final String difficultyLevel;
  final String genre;
  final String lessonType;
  final String scenarioContext;
  final List<String> speakerNames;
  final List<String> speakerVoices;
  final List<DialogueLine> script;
  final String? srtContent;
  final String? localWavPath;
  final DateTime? createdAt;
  final DraftStatus status;
  final double uploadProgress;
  final String? error;
  final Map<String, String>? cachedTranslations; // code -> srt

  Draft({
    required this.id,
    required this.title,
    required this.targetLanguage,
    required this.targetLanguageCode,
    required this.difficultyLevel,
    required this.genre,
    required this.lessonType,
    required this.scenarioContext,
    required this.speakerNames,
    required this.speakerVoices,
    required this.script,
    this.srtContent,
    this.localWavPath,
    this.createdAt,
    this.status = DraftStatus.draft,
    this.uploadProgress = 0.0,
    this.error,
    this.cachedTranslations,
  });

  Draft copyWith({
    int? id,
    String? title,
    String? targetLanguage,
    String? targetLanguageCode,
    String? difficultyLevel,
    String? genre,
    String? lessonType,
    String? scenarioContext,
    List<String>? speakerNames,
    List<String>? speakerVoices,
    List<DialogueLine>? script,
    String? srtContent,
    String? localWavPath,
    DateTime? createdAt,
    DraftStatus? status,
    double? uploadProgress,
    String? error,
    Map<String, String>? cachedTranslations,
  }) {
    return Draft(
      id: id ?? this.id,
      title: title ?? this.title,
      targetLanguage: targetLanguage ?? this.targetLanguage,
      targetLanguageCode: targetLanguageCode ?? this.targetLanguageCode,
      difficultyLevel: difficultyLevel ?? this.difficultyLevel,
      genre: genre ?? this.genre,
      lessonType: lessonType ?? this.lessonType,
      scenarioContext: scenarioContext ?? this.scenarioContext,
      speakerNames: speakerNames ?? this.speakerNames,
      speakerVoices: speakerVoices ?? this.speakerVoices,
      script: script ?? this.script,
      srtContent: srtContent ?? this.srtContent,
      localWavPath: localWavPath ?? this.localWavPath,
      createdAt: createdAt ?? this.createdAt,
      status: status ?? this.status,
      uploadProgress: uploadProgress ?? this.uploadProgress,
      error: error ?? this.error,
      cachedTranslations: cachedTranslations ?? this.cachedTranslations,
    );
  }
}

class DialogueLine {
  final String? id;
  final String? characterName;
  final String? text;
  final String? emotionModifier;

  DialogueLine({
    this.id,
    this.characterName,
    this.text,
    this.emotionModifier,
  });
}
