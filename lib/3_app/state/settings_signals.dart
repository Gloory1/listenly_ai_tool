import 'package:signals_flutter/signals_flutter.dart';
import '../../2_domain/entities/app_config.dart';
import '../../2_domain/repositories/config_repository.dart';
import '../../core/di/service_locator.dart';
import '../../core/auth/google_auth_service.dart';

class SettingsState {
  final _configRepository = sl<ConfigRepository>();

  final config = signal<AppConfig>(AppConfig(id: 0));
  final isSaving = signal<bool>(false);

  Future<void> loadConfig() async {
    final result = await _configRepository.getConfig();
    config.value = result;
  }

  void updateVertexJson(String val) => config.value = config.value.copyWith(vertexAiCredentialsJson: val);
  void updateProjectId(String val) => config.value = config.value.copyWith(gcpProjectId: val);
  void updateRegion(String val) => config.value = config.value.copyWith(gcpRegion: val);
  void updateLlmModel(String val) => config.value = config.value.copyWith(selectedLlmModel: val);
  void updateTtsModel(String val) => config.value = config.value.copyWith(selectedTtsModel: val);
  void updateSupabaseUrl(String val) => config.value = config.value.copyWith(supabaseUrl: val);
  void updateSupabaseKey(String val) => config.value = config.value.copyWith(supabaseAnonKey: val);

  void updateLastUsed({
    int? languageId,
    int? levelId,
    int? genreId,
    String? lessonType,
    int? speakerCount,
    List<String>? speakerNames,
    List<String>? speakerVoices,
    String? audioFormat,
    String? globalEmotion,
    int? wordCount,
    String? context,
    bool? isManualMode,
  }) {
    config.value = config.value.copyWith(
      lastLanguageId: languageId,
      lastLevelId: levelId,
      lastGenreId: genreId,
      lastLessonType: lessonType,
      lastSpeakerCount: speakerCount,
      lastSpeakerNames: speakerNames,
      lastSpeakerVoices: speakerVoices,
      lastAudioFormat: audioFormat,
      lastGlobalEmotion: globalEmotion,
      lastWordCount: wordCount,
      lastContext: context,
      lastIsManualMode: isManualMode,
    );
  }

  Future<void> save() async {
    isSaving.value = true;
    try {
      await _configRepository.saveConfig(config.value);
      // Invalidate the cached GCP OAuth token so that any credential
      // change takes effect immediately on the next API call.
      sl<GoogleAuthService>().invalidateCache();
    } finally {
      isSaving.value = false;
    }
  }
}

final settingsState = SettingsState();
