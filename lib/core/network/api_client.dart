import 'package:dio/dio.dart';
import '../di/service_locator.dart';
import '../../2_domain/repositories/config_repository.dart';

class ApiClient {
  late final Dio _dio;
  final ConfigRepository _configRepository = sl<ConfigRepository>();

  ApiClient({String? baseUrl}) {
    _dio = Dio(BaseOptions(
      baseUrl: baseUrl ?? '',
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
    ));

    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) async {
        final config = await _configRepository.getConfig();

        // Dynamically set baseUrl from config on first request (e.g., first run)
        if (options.baseUrl.isEmpty) {
          if (config.supabaseUrl != null && config.supabaseUrl!.isNotEmpty) {
            options.baseUrl = config.supabaseUrl!;
          } else {
            return handler.reject(
              DioException(
                requestOptions: options,
                error: 'Supabase URL is not configured. Please go to Settings.',
                type: DioExceptionType.cancel,
              ),
            );
          }
        }

        // Inject only the two headers required by the Supabase REST API
        if (config.supabaseAnonKey != null && config.supabaseAnonKey!.isNotEmpty) {
          options.headers['apikey'] = config.supabaseAnonKey;
          options.headers['Authorization'] = 'Bearer ${config.supabaseAnonKey}';
        }

        return handler.next(options);
      },
    ));
  }

  Dio get instance => _dio;
}
