import '../../2_domain/entities/app_config.dart';
import '../../2_domain/entities/draft.dart';
import '../../2_domain/entities/lesson_config.dart';
import '../../2_domain/repositories/tts_repository.dart';
import '../../2_domain/repositories/config_repository.dart';
import '../../core/utils/audio_processor.dart';
import '../../core/utils/tts_voice_constants.dart';
import '../sources/google_tts_source.dart';

/// Concrete TTS repository backed by [GoogleTtsSource] (Gemini TTS on Vertex AI).
///
/// Reads [AppConfig] at call-time so Settings changes take effect without restart.
/// Synthesizes lines sequentially — the Google TTS API is rate-limited and
/// sequential synthesis avoids overwhelming the endpoint.
class GoogleTtsRepository implements TtsRepository {
  final GoogleTtsSource _source;
  final ConfigRepository _configRepository;

  GoogleTtsRepository(this._source, this._configRepository);

  @override
  int get sampleRate => GoogleTtsSource.sampleRate;

  @override
  int get bitDepth => GoogleTtsSource.bitDepth;

  @override
  int get channels => GoogleTtsSource.channels;

  @override
  Future<List<AudioSegment>> synthesizeLines({
    required List<DialogueLine> lines,
    required LessonConfig config,
    void Function(int completed, int total)? onLineCompleted,
  }) async {
    final appConfig = await _configRepository.getConfig();
    _validateTtsConfig(appConfig);

    // Build speaker → voice mapping
    // Use selected voices if available and matching speaker count;
    // otherwise fallback to automatic cycling.
    final Map<String, String> voiceMap = {};
    if (config.speakerVoices.length == config.speakerNames.length) {
      for (int i = 0; i < config.speakerNames.length; i++) {
        voiceMap[config.speakerNames[i]] = config.speakerVoices[i];
      }
    } else {
      voiceMap.addAll(TtsVoiceConstants.assignVoices(config.speakerNames));
    }

    final fallbackVoice = TtsVoiceConstants.all[0].name;

    final List<AudioSegment> segments = [];

    for (int i = 0; i < lines.length; i++) {
      final line = lines[i];

      // Skip lines with no speakable text
      final text = line.text?.trim() ?? '';
      if (text.isEmpty) {
        onLineCompleted?.call(i + 1, lines.length);
        continue;
      }

      // Resolve the voice for this speaker; fall back to the default if unknown
      final speaker = line.characterName?.trim() ?? '';
      final voice = voiceMap[speaker] ?? fallbackVoice;

      // Determine mime type based on selected format
      final mimeType = config.audioFormat == 'mp3' ? 'audio/mpeg' : 'audio/wav';

      // Reconstruct the line with emotion modifiers but EXCLUDING the speaker name prefix.
      // The speaker name is passed separately as a system instruction to the model.
      final emotionPrefix =
          line.emotionModifier != null ? '[${line.emotionModifier}] ' : '';
      final fullTtsText = '$emotionPrefix$text';

      final pcmBytes = await _source.synthesizeLine(
        text: fullTtsText,
        voiceName: voice,
        appConfig: appConfig,
        speakerName: speaker.isNotEmpty ? speaker : null,
        globalEmotion: config.globalEmotion,
        mimeType: mimeType,
      );

      segments.add(
        AudioSegment(
          pcmData: pcmBytes,
          text: text,
          characterName: speaker.isNotEmpty ? speaker : null,
          emotionModifier: line.emotionModifier,
        ),
      );

      // Notify the UI layer of per-line progress
      onLineCompleted?.call(i + 1, lines.length);
    }

    return segments;
  }

  /// Validates that all required TTS-related config fields are present.
  void _validateTtsConfig(AppConfig appConfig) {
    final missing = <String>[];
    if (appConfig.vertexAiCredentialsJson == null ||
        appConfig.vertexAiCredentialsJson!.isEmpty) {
      missing.add('Service Account JSON');
    }
    if (appConfig.gcpProjectId == null || appConfig.gcpProjectId!.isEmpty) {
      missing.add('GCP Project ID');
    }
    if (appConfig.gcpRegion == null || appConfig.gcpRegion!.isEmpty) {
      missing.add('GCP Region');
    }
    if (appConfig.selectedTtsModel == null ||
        appConfig.selectedTtsModel!.isEmpty) {
      missing.add('TTS Model');
    }
    if (missing.isNotEmpty) {
      throw Exception(
        'Missing required TTS settings: ${missing.join(', ')}. '
        'Please configure them in the Settings screen.',
      );
    }
  }
}
