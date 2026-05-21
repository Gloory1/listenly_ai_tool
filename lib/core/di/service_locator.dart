import 'package:get_it/get_it.dart';
import '../../1_data/sources/isar_service.dart';
import '../../1_data/repositories/isar_config_repository.dart';
import '../../2_domain/repositories/config_repository.dart';
import '../../1_data/repositories/isar_draft_repository.dart';
import '../../2_domain/repositories/draft_repository.dart';
import '../network/api_client.dart';
import '../../1_data/repositories/supabase_metadata_repository.dart';
import '../../2_domain/repositories/metadata_repository.dart';

// LLM / Script Generation
import '../../core/auth/google_auth_service.dart';
import '../../1_data/sources/vertex_ai_llm_source.dart';
import '../../1_data/repositories/vertex_ai_llm_repository.dart';
import '../../2_domain/repositories/llm_repository.dart';
import '../../2_domain/usecases/generate_script_usecase.dart';

// TTS / Audio Synthesis
import '../../1_data/sources/google_tts_source.dart';
import '../../1_data/repositories/google_tts_repository.dart';
import '../../2_domain/repositories/tts_repository.dart';
import '../../2_domain/usecases/synthesize_audio_usecase.dart';

// Publish Pipeline
import '../../1_data/sources/supabase_storage_source.dart';
import '../../2_domain/usecases/publish_lesson_usecase.dart';

final sl = GetIt.instance;

Future<void> initServiceLocator() async {
  // ── Infrastructure ────────────────────────────────────────────────────────
  final isarService = IsarService();
  await isarService.init();
  sl.registerSingleton<IsarService>(isarService);

  // Shared OAuth2 token cache — one instance serves both LLM and TTS
  sl.registerLazySingleton<GoogleAuthService>(() => GoogleAuthService());

  // ── Network ──────────────────────────────────────────────────────────────
  sl.registerLazySingleton<ApiClient>(() => ApiClient());

  // ── Data Sources ─────────────────────────────────────────────────────────
  sl.registerLazySingleton<VertexAiLlmSource>(
    () => VertexAiLlmSource(sl()),
  );
  sl.registerLazySingleton<GoogleTtsSource>(
    () => GoogleTtsSource(sl()),
  );
  sl.registerLazySingleton<SupabaseStorageSource>(
    () => SupabaseStorageSource(),
  );

  // ── Repositories ─────────────────────────────────────────────────────────
  sl.registerLazySingleton<ConfigRepository>(
    () => IsarConfigRepository(sl()),
  );
  sl.registerLazySingleton<DraftRepository>(
    () => IsarDraftRepository(sl()),
  );
  sl.registerLazySingleton<MetadataRepository>(
    () => SupabaseMetadataRepository(sl()),
  );
  sl.registerLazySingleton<LlmRepository>(
    () => VertexAiLlmRepository(sl<VertexAiLlmSource>(), sl<ConfigRepository>()),
  );
  sl.registerLazySingleton<TtsRepository>(
    () => GoogleTtsRepository(sl<GoogleTtsSource>(), sl<ConfigRepository>()),
  );

  // ── Use Cases ────────────────────────────────────────────────────────────
  sl.registerLazySingleton<GenerateScriptUseCase>(
    () => GenerateScriptUseCase(sl()),
  );
  sl.registerLazySingleton<SynthesizeAudioUseCase>(
    () => SynthesizeAudioUseCase(sl()),
  );
  sl.registerLazySingleton<PublishLessonUseCase>(
    () => PublishLessonUseCase(
      llmRepository: sl(),
      configRepository: sl(),
      storageSource: sl(),
      apiClient: sl(),
    ),
  );
}
