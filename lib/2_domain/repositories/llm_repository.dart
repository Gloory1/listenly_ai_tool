import '../entities/lesson_config.dart';
import '../entities/translated_content.dart';

/// Abstract contract for the LLM repository.
/// The domain layer depends on this interface, never on concrete implementations.
abstract class LlmRepository {
  /// Sends [config] to the configured LLM and returns the generated raw script text.
  /// The returned text must follow the ScriptPad format:
  ///   SpeakerName: [emotion] Spoken text.
  Future<String> generateScript(LessonConfig config);

  /// Translates lesson metadata and a clean SRT file into [targetLanguageName].
  Future<TranslatedContent> translateLessonContent({
    required String originalTitle,
    required String originalSubtitle,
    required String cleanSrtContent,
    required String targetLanguageName,
  });

  /// Translates a clean SRT file (no speaker names) into [targetLanguageName].
  ///
  /// [cleanSrtContent] — SRT with index/timestamp lines intact, only text lines translated.
  /// [targetLanguageName] — e.g., "French", "Arabic", "Japanese"
  ///
  /// Returns a translated SRT string preserving the original structure exactly.
  Future<String> translateSrt({
    required String cleanSrtContent,
    required String targetLanguageName,
  });
}
