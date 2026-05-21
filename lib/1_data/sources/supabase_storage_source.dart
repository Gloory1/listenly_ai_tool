import 'dart:convert';
import 'dart:typed_data';
import 'package:dio/dio.dart';
import '../../2_domain/entities/app_config.dart';

/// Uploads files to Supabase Storage via the Supabase Storage REST API.
///
/// Uses the configured Supabase URL and anon key from [AppConfig] — no separate
/// auth is needed since Supabase Storage accepts the anon key for authorized uploads.
class SupabaseStorageSource {
  late final Dio _dio;

  SupabaseStorageSource() {
    _dio = Dio(
      BaseOptions(
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 120),
      ),
    );
  }

  /// Uploads [bytes] to Supabase Storage.
  ///
  /// [bucket]      — Storage bucket name, e.g. `"lessons-audio"`, `"lessons-srt"`.
  /// [objectPath]  — Path within the bucket, e.g. `"uuid/lesson.wav"`.
  /// [contentType] — MIME type, e.g. `"audio/wav"`, `"text/plain"`.
  ///
  /// Returns the **public** URL of the uploaded file.
  Future<String> uploadBytes({
    required Uint8List bytes,
    required String bucket,
    required String objectPath,
    required String contentType,
    required AppConfig appConfig,
  }) async {
    _validateConfig(appConfig);

    final baseUrl = appConfig.supabaseUrl!.trim().replaceAll(RegExp(r'/$'), '');
    final uploadUrl = '$baseUrl/storage/v1/object/$bucket/$objectPath';

    await _dio.put(
      uploadUrl,
      data: Stream.fromIterable([bytes]),
      options: Options(
        headers: {
          'Authorization': 'Bearer ${appConfig.supabaseAnonKey}',
          'apikey': appConfig.supabaseAnonKey,
          'Content-Type': contentType,
          'Content-Length': bytes.length.toString(),
          // Overwrite if a file with this path already exists (idempotent retries)
          'x-upsert': 'true',
        },
        contentType: contentType,
      ),
    );

    // Construct the public URL (assumes bucket is set to public)
    return '$baseUrl/storage/v1/object/public/$bucket/$objectPath';
  }

  /// Uploads a plain UTF-8 string as a text file.
  Future<String> uploadText({
    required String text,
    required String bucket,
    required String objectPath,
    required AppConfig appConfig,
    required String contentType,
  }) {
    // Proper UTF-8 encoding
    final bytes = Uint8List.fromList(utf8.encode(text));
    return uploadBytes(
      bytes: bytes,
      bucket: bucket,
      objectPath: objectPath,
      contentType: contentType, // Use the passed value
      appConfig: appConfig,
    );
  }

  void _validateConfig(AppConfig config) {
    final missing = <String>[];
    if (config.supabaseUrl == null || config.supabaseUrl!.isEmpty) {
      missing.add('Supabase URL');
    }
    if (config.supabaseAnonKey == null || config.supabaseAnonKey!.isEmpty) {
      missing.add('Supabase Anon Key');
    }
    if (missing.isNotEmpty) {
      throw Exception(
        'Missing required Supabase settings: ${missing.join(', ')}. '
        'Please configure them in the Settings screen.',
      );
    }
  }
}
