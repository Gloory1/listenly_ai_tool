import 'dart:convert';
import 'dart:typed_data';
import 'package:dio/dio.dart';
import '../../core/auth/google_auth_service.dart';
import '../../2_domain/entities/app_config.dart';

/// Synthesizes speech for a single dialogue line using the Gemini TTS model
/// hosted on Vertex AI (`generateContent` with audio response modality).
class GoogleTtsSource {
  static const int _sampleRate = 24000;
  static const int _bitDepth = 16;
  static const int _channels = 1;

  // Standard WAV header length — stripped ONLY before PCM stitching for WAV format
  static const int _wavHeaderBytes = 44;

  final GoogleAuthService _authService;
  final Dio _dio;

  GoogleTtsSource(this._authService)
      : _dio = Dio(
          BaseOptions(
            connectTimeout: const Duration(seconds: 30),
            receiveTimeout: const Duration(seconds: 60),
            headers: {'Content-Type': 'application/json'},
          ),
        );

  static int get sampleRate => _sampleRate;
  static int get bitDepth => _bitDepth;
  static int get channels => _channels;

  /// Synthesizes speech for a single [text] utterance.
  ///
  /// [mimeType] — "audio/wav" or "audio/mpeg" (for MP3)
  Future<Uint8List> synthesizeLine({
    required String text,
    required String voiceName,
    required AppConfig appConfig,
    String? speakerName,
    String? globalEmotion,
    String mimeType = 'audio/wav',
  }) async {
    if (text.trim().isEmpty) {
      return Uint8List(_sampleRate ~/ 5 * _channels * (_bitDepth ~/ 8));
    }

    final endpoint = _buildEndpointUrl(appConfig);
    final accessToken = await _authService.getAccessToken(
      appConfig.vertexAiCredentialsJson!,
    );

    final fullText =
        'Instructions: Perform the text below. Values in [brackets] are performance cues—act them out but DO NOT speak them.\n'
        '${globalEmotion != null ? "Overall Mood: $globalEmotion. " : ""}\n\n'
        'Text: ${text.trim()}';

    final requestBody = {
      'contents': [
        {
          'role': 'user',
          'parts': [
            {'text': fullText},
          ],
        },
      ],
      'generationConfig': {
        'responseModalities': ['AUDIO'],
        'speechConfig': {
          'voiceConfig': {
            'prebuiltVoiceConfig': {'voiceName': voiceName},
          },
        },
      },
    };

    try {
      final response = await _dio.post(
        endpoint,
        data: requestBody,
        options: Options(headers: {'Authorization': 'Bearer $accessToken'}),
      );

      return _processAudioResponse(response.data, mimeType);
    } on DioException catch (e) {
      final responseData = e.response?.data;
      if (responseData != null) {
        throw Exception(
          'Gemini TTS Error \n(${e.response?.statusCode}): ${jsonEncode(responseData)}',
        );
      }
      rethrow;
    }
  }

  String _buildEndpointUrl(AppConfig config) {
    final region = config.gcpRegion!.trim();
    final projectId = config.gcpProjectId!.trim();
    final model = config.selectedTtsModel!.trim();

    return 'https://$region-aiplatform.googleapis.com/v1/projects/$projectId'
        '/locations/$region/publishers/google/models/$model:generateContent';
  }

  /// Processes the API response, decodes base64, and handles format-specific cleaning.
  Uint8List _processAudioResponse(Map<String, dynamic> responseData, String mimeType) {
    try {
      final candidates = responseData['candidates'] as List<dynamic>?;
      if (candidates == null || candidates.isEmpty) {
        throw Exception('TTS response contained no audio candidates.');
      }

      final content = candidates[0]['content'] as Map<String, dynamic>?;
      final parts = content?['parts'] as List<dynamic>?;
      if (parts == null || parts.isEmpty) {
        throw Exception('TTS response contained no content parts.');
      }

      final inlineData = parts[0]['inlineData'] as Map<String, dynamic>?;
      final base64Audio = inlineData?['data'] as String?;
      
      if (base64Audio == null || base64Audio.isEmpty) {
        throw Exception('TTS response did not contain audio data.');
      }

      final audioBytes = base64Decode(base64Audio);

      // Format-specific processing:
      if (mimeType == 'audio/wav') {
        // Strip WAV header to return raw PCM for the stitcher
        if (audioBytes.length > _wavHeaderBytes) {
          return audioBytes.sublist(_wavHeaderBytes);
        }
        return Uint8List(0);
      }

      // MP3 and others are returned as-is
      return audioBytes;
    } catch (e) {
      if (e is Exception) rethrow;
      throw Exception('Failed to parse TTS response: $e');
    }
  }
}
