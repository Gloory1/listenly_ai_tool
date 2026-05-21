/// Immutable value object holding all parameters required to generate a lesson script.
/// This is a pure domain entity — no Flutter or framework dependencies.
class LessonConfig {
  final String targetLanguage;
  final String targetLanguageCode;
  final String difficultyLevel; // e.g., "A1", "B2", "C1"
  final String genre;           // e.g., "Daily Conversation", "Business"
  final String lessonType;      // e.g., "Dialogue", "Monologue"
  final String scenarioContext; // Free-text description from the user
  final String? globalEmotion;   // Optional global emotion to apply to all speakers
  final int? targetWordCount;    // Optional target word count for the script
  final String audioFormat;      // "wav" or "mp3"
  final List<String> speakerNames; // Ordered list of speaker names
  final List<String> speakerVoices; // Ordered list of voice names (e.g. "Aoede", "Puck")

  const LessonConfig({
    required this.targetLanguage,
    required this.targetLanguageCode,
    required this.difficultyLevel,
    required this.genre,
    required this.lessonType,
    required this.scenarioContext,
    this.globalEmotion,
    this.targetWordCount,
    this.audioFormat = 'wav',
    required this.speakerNames,
    required this.speakerVoices,
  });

  int get speakerCount => speakerNames.length;

  LessonConfig copyWith({
    String? targetLanguage,
    String? targetLanguageCode,
    String? difficultyLevel,
    String? genre,
    String? lessonType,
    String? scenarioContext,
    String? globalEmotion,
    int? targetWordCount,
    String? audioFormat,
    List<String>? speakerNames,
    List<String>? speakerVoices,
  }) {
    return LessonConfig(
      targetLanguage: targetLanguage ?? this.targetLanguage,
      targetLanguageCode: targetLanguageCode ?? this.targetLanguageCode,
      difficultyLevel: difficultyLevel ?? this.difficultyLevel,
      genre: genre ?? this.genre,
      lessonType: lessonType ?? this.lessonType,
      scenarioContext: scenarioContext ?? this.scenarioContext,
      globalEmotion: globalEmotion ?? this.globalEmotion,
      targetWordCount: targetWordCount ?? this.targetWordCount,
      audioFormat: audioFormat ?? this.audioFormat,
      speakerNames: speakerNames ?? this.speakerNames,
      speakerVoices: speakerVoices ?? this.speakerVoices,
    );
  }
}
