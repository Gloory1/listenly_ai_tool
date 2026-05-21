import '../entities/lesson_config.dart';
import '../repositories/llm_repository.dart';

/// Use case: Generate a lesson script via the configured LLM.
///
/// This is the single domain-level entry point for AI script generation.
/// It is dependency-inverted: it depends on the [LlmRepository] abstraction,
/// not on any concrete API implementation.
class GenerateScriptUseCase {
  final LlmRepository _repository;

  const GenerateScriptUseCase(this._repository);

  /// Executes the script generation for the given [config].
  ///
  /// Returns the raw script text in ScriptPad format:
  ///   SpeakerName: [emotion] Spoken text.
  ///
  /// Throws an [Exception] with a user-readable message on failure.
  Future<String> call(LessonConfig config) {
    if (config.speakerNames.isEmpty) {
      throw Exception('At least one speaker name must be provided.');
    }
    if (config.scenarioContext.trim().isEmpty) {
      throw Exception('A scenario description is required to generate a script.');
    }
    return _repository.generateScript(config);
  }
}
