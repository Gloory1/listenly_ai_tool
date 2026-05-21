import '../../2_domain/entities/lesson_config.dart';
import '../../2_domain/entities/translated_content.dart';
import '../../2_domain/repositories/llm_repository.dart';
import '../../2_domain/repositories/config_repository.dart';
import '../sources/vertex_ai_llm_source.dart';

class VertexAiLlmRepository implements LlmRepository {
  final VertexAiLlmSource _source;
  final ConfigRepository _configRepository;

  VertexAiLlmRepository(this._source, this._configRepository);

  @override
  Future<String> generateScript(LessonConfig config) async {
    final appConfig = await _configRepository.getConfig();
    return _source.generateScript(config: config, appConfig: appConfig);
  }

  @override
  Future<TranslatedContent> translateLessonContent({
    required String originalTitle,
    required String originalSubtitle,
    required String cleanSrtContent,
    required String targetLanguageName,
  }) async {
    final appConfig = await _configRepository.getConfig();
    final result = await _source.translateLessonContent(
      originalTitle: originalTitle,
      originalSubtitle: originalSubtitle,
      cleanSrtContent: cleanSrtContent,
      targetLanguageName: targetLanguageName,
      appConfig: appConfig,
    );

    return TranslatedContent(
      title: result['title'] ?? '',
      subtitle: result['subtitle'] ?? '',
      srt: result['srt'] ?? '',
    );
  }

  @override
  Future<String> translateSrt({
    required String cleanSrtContent,
    required String targetLanguageName,
  }) async {
    final appConfig = await _configRepository.getConfig();
    return _source.translateSrt(
      cleanSrtContent: cleanSrtContent,
      targetLanguageName: targetLanguageName,
      appConfig: appConfig,
    );
  }
}
