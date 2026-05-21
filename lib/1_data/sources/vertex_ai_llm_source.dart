import 'dart:convert';

import 'package:dio/dio.dart';
import '../../core/auth/google_auth_service.dart';
import '../../2_domain/entities/lesson_config.dart';
import '../../2_domain/entities/app_config.dart';

/// Data source responsible for calling the Vertex AI Gemini `generateContent` API.
/// Authentication is handled by [GoogleAuthService] using the stored service account credentials.
class VertexAiLlmSource {
  final GoogleAuthService _authService;

  // A dedicated Dio instance for Vertex AI — separate from the Supabase client
  late final Dio _dio;

  VertexAiLlmSource(this._authService) {
    _dio = Dio(
      BaseOptions(
        connectTimeout: const Duration(seconds: 60),
        receiveTimeout: const Duration(seconds: 120),
        headers: {'Content-Type': 'application/json'},
      ),
    );
  }

  /// Generates a dialogue script by calling Vertex AI's Gemini `generateContent` endpoint.
  ///
  /// [config] — The full lesson configuration (language, level, genre, speakers, etc.)
  /// [appConfig] — The user's stored credentials (project ID, region, model, SA JSON)
  ///
  /// Returns the raw script text in the expected TextPad format:
  ///   SpeakerName: [emotion] Spoken text.
  Future<String> generateScript({
    required LessonConfig config,
    required AppConfig appConfig,
  }) async {
    _validateConfig(appConfig);

    // Resolve the Vertex AI endpoint URL
    final endpoint = _buildEndpointUrl(appConfig);

    // Get a valid OAuth2 Bearer token for this service account
    final accessToken =
        await _authService.getAccessToken(appConfig.vertexAiCredentialsJson!);

    // Build the structured prompt
    final prompt = _buildScriptPrompt(config);

    // Construct the Vertex AI request body (Gemini generateContent format)
    final requestBody = {
      'contents': [
        {
          'role': 'user',
          'parts': [
            {'text': prompt},
          ],
        },
      ],
      'generationConfig': {
        'temperature': 0.8,
        'topP': 0.95,
        'maxOutputTokens': 8192,
        'candidateCount': 1,
      },
      'safetySettings': [
        {
          'category': 'HARM_CATEGORY_DANGEROUS_CONTENT',
          'threshold': 'BLOCK_ONLY_HIGH',
        },
      ],
    };

    try {
      final response = await _dio.post(
        endpoint,
        data: requestBody,
        options: Options(
          headers: {'Authorization': 'Bearer $accessToken'},
        ),
      );

      return _parseResponse(response.data);
    } on DioException catch (e) {
      final responseData = e.response?.data;
      if (responseData != null) {
        throw Exception('Vertex AI Error \n(${e.response?.statusCode}): ${jsonEncode(responseData)}');
      }
      rethrow;
    }
  }

  /// Builds the full Vertex AI `generateContent` endpoint URL.
  /// Format: https://{region}-aiplatform.googleapis.com/v1/projects/{project}/locations/{region}/publishers/google/models/{model}:generateContent
  String _buildEndpointUrl(AppConfig config) {
    final region = config.gcpRegion!.trim();
    final projectId = config.gcpProjectId!.trim();
    final model = config.selectedLlmModel!.trim();

    return 'https://$region-aiplatform.googleapis.com/v1/projects/$projectId'
        '/locations/$region/publishers/google/models/$model:generateContent';
  }

  /// Parses the Vertex AI response and extracts the generated text from the
  /// first candidate's first text part.
  String _parseResponse(Map<String, dynamic> responseData) {
    try {
      final candidates = responseData['candidates'] as List<dynamic>;
      if (candidates.isEmpty) {
        throw Exception('Vertex AI returned no candidates in the response.');
      }

      final firstCandidate = candidates[0] as Map<String, dynamic>;

      // Check for finish reason issues
      final finishReason = firstCandidate['finishReason'] as String?;
      if (finishReason == 'SAFETY') {
        throw Exception(
          'Content was blocked by Vertex AI safety filters. '
          'Try adjusting your scenario description.',
        );
      }

      final content = firstCandidate['content'] as Map<String, dynamic>;
      final parts = content['parts'] as List<dynamic>;
      if (parts.isEmpty) {
        throw Exception('Vertex AI returned an empty content part.');
      }

      final text = (parts[0] as Map<String, dynamic>)['text'] as String;
      return text.trim();
    } catch (e) {
      if (e is Exception) rethrow;
      throw Exception('Failed to parse Vertex AI response: $e');
    }
  }

  /// Validates that all required AppConfig fields for Vertex AI are present.
  void _validateConfig(AppConfig config) {
    final missing = <String>[];
    if (config.vertexAiCredentialsJson == null ||
        config.vertexAiCredentialsJson!.isEmpty) {
      missing.add('Service Account JSON');
    }
    if (config.gcpProjectId == null || config.gcpProjectId!.isEmpty) {
      missing.add('GCP Project ID');
    }
    if (config.gcpRegion == null || config.gcpRegion!.isEmpty) {
      missing.add('GCP Region');
    }
    if (config.selectedLlmModel == null || config.selectedLlmModel!.isEmpty) {
      missing.add('LLM Model');
    }
    if (missing.isNotEmpty) {
      throw Exception(
        'Missing required settings: ${missing.join(', ')}. '
        'Please configure them in the Settings screen.',
      );
    }
  }

  /// Builds the master prompt for the Gemini model to generate a lesson script.
  String _buildScriptPrompt(LessonConfig config) {
    // Determine target length
    final lengthInstruction = config.targetWordCount != null 
        ? 'Generate a script with approximately ${config.targetWordCount} words.' 
        : 'Generate exactly ${_estimateLineCount(config.difficultyLevel)} lines of dialogue.';
    
    final globalEmotionInstruction = config.globalEmotion != null 
        ? 'Apply the global emotion "${config.globalEmotion}" throughout the conversation.' 
        : '';

    final speakersFormatted = config.speakerNames.join(', ');

    return '''
You are an expert language learning script writer for the "Listenly" audio lesson app.
Your task is to generate a natural, authentic, and pedagogically sound dialogue script.

LESSON PARAMETERS:
- Target Language: ${config.targetLanguage}
- Difficulty Level: ${config.difficultyLevel}
- Genre / Setting: ${config.genre}
- Lesson Type: ${config.lessonType}
- Scenario Description: ${config.scenarioContext}
- Number of Speakers: ${config.speakerCount}
- Speaker Names: $speakersFormatted
$globalEmotionInstruction

STRICT OUTPUT FORMAT:
Your response MUST follow this exact structure:
Title: [A catchy title for the lesson]
Subtitle: [A short, engaging subtitle or summary]

[Start of Dialogue Script]
SpeakerName: [emotion1 emotion2] Spoken text fragment [emotion3] rest of the text.

RULES:
1. Use ONLY these speaker names: $speakersFormatted
2. EMOTION TAGS: 
   - Every line MUST start with an emotion tag immediately after the colon: "Name: [tag] ..."
   - All emotion tags MUST be written in ENGLISH, regardless of the target language of the lesson.
   - You can and SHOULD insert emotion tags BETWEEN sentences or phrases within the same line to guide the TTS prosody dynamically.
   - You can include multiple emotions or modifiers in the same brackets, separated by a space. Examples: [sad slow], [happy excited], [serious whisper], [calm thoughtful].
   - If a global emotion was provided ($globalEmotionInstruction), integrate it into your tags (always in English).
3. Every line MUST have at least one emotion modifier at the start.
4. The spoken dialogue text MUST be entirely in ${config.targetLanguage}.
5. $lengthInstruction
6. Calibrate vocabulary and grammar to the ${config.difficultyLevel} difficulty level:
   - A1/A2: Very simple vocabulary, short sentences, high-frequency words only.
   - B1/B2: Intermediate vocabulary, varied sentence structures, some idiomatic expressions.
   - C1/C2: Advanced vocabulary, complex grammar, natural native-like expressions.
7. Make the conversation flow naturally and contextually — it should feel like a real recording.
8. Do NOT output any introduction, explanation, notes, or any text other than the title, subtitle, and script lines themselves.

EXAMPLE FORMAT (do not copy this content, only follow this structure):
Title: A Surprise Encounter
Subtitle: Two friends meet unexpectedly at a busy train station.

Maria: [excited fast] Bonjour! [happy] Je suis tellement contente de te voir!
Jean: [warm calm] Moi aussi, Maria. [thoughtful] Comment s'est passé ton voyage?
Maria: [tired slow] C'était long, [exhausted] mais très intéressant.

Now generate the title, subtitle, and script for the scenario described above:
''';
  }

  /// Returns a target dialogue line count appropriate for the difficulty level.
  int _estimateLineCount(String level) {
    final normalized = level.trim().toUpperCase();
    if (normalized.startsWith('A')) return 12;
    if (normalized.startsWith('B')) return 16;
    if (normalized.startsWith('C')) return 20;
    return 14; // Sensible default
  }

  // ── Full Lesson Translation ───────────────────────────────────────────────

  /// Translates title, subtitle, and SRT in one go.
  Future<Map<String, String>> translateLessonContent({
    required String originalTitle,
    required String originalSubtitle,
    required String cleanSrtContent,
    required String targetLanguageName,
    required AppConfig appConfig,
  }) async {
    _validateConfig(appConfig);

    final endpoint = _buildEndpointUrl(appConfig);
    final accessToken =
        await _authService.getAccessToken(appConfig.vertexAiCredentialsJson!);

    final prompt = '''
You are a professional translator. Your task is to translate a lesson's metadata and its subtitles into $targetLanguageName.

STRICT OUTPUT FORMAT:
Your response must follow this EXACT structure with these XML-like tags:
<title>Translated Title Here</title>
<subtitle>Translated Subtitle Here</subtitle>
<srt>
[FULL TRANSLATED SRT HERE]
</srt>

SRT RULES:
1. Keep ALL index lines and timestamp lines EXACTLY as-is.
2. Translate ONLY the text lines.
3. Output NOTHING except the tags and their contents.

INPUT DATA:
Title: $originalTitle
Subtitle: $originalSubtitle

SRT:
$cleanSrtContent
''';

    final requestBody = {
      'contents': [
        {
          'role': 'user',
          'parts': [
            {'text': prompt},
          ],
        },
      ],
      'generationConfig': {
        'temperature': 0.2,
        'maxOutputTokens': 8192,
      },
    };

    final response = await _dio.post(
      endpoint,
      data: requestBody,
      options: Options(headers: {'Authorization': 'Bearer $accessToken'}),
    );

    final rawText = _parseResponse(response.data);

    return _parseTranslatedContent(rawText);
  }

  Map<String, String> _parseTranslatedContent(String rawText) {
    final titleMatch =
        RegExp(r'<title>(.*?)</title>', dotAll: true).firstMatch(rawText);
    final subtitleMatch =
        RegExp(r'<subtitle>(.*?)</subtitle>', dotAll: true).firstMatch(rawText);
    final srtMatch = RegExp(r'<srt>(.*?)</srt>', dotAll: true).firstMatch(rawText);

    return {
      'title': titleMatch?.group(1)?.trim() ?? '',
      'subtitle': subtitleMatch?.group(1)?.trim() ?? '',
      'srt': srtMatch?.group(1)?.trim() ?? '',
    };
  }

  // ── SRT Translation ────────────────────────────────────────────────────────

  /// Translates a clean SRT file into [targetLanguageName] using Gemini.
  ///
  /// The prompt instructs the model to preserve all structural lines
  /// (index numbers, timestamps, blank separators) and translate only text lines.
  Future<String> translateSrt({
    required String cleanSrtContent,
    required String targetLanguageName,
    required AppConfig appConfig,
  }) async {
    _validateConfig(appConfig);

    final endpoint = _buildEndpointUrl(appConfig);
    final accessToken =
        await _authService.getAccessToken(appConfig.vertexAiCredentialsJson!);

    final prompt = '''
You are a professional subtitle translator. Your ONLY job is to translate subtitle text lines.

TARGET LANGUAGE: $targetLanguageName

STRICT RULES — follow these with zero exceptions:
1. Keep ALL index lines (single integers like "1", "2", "3") EXACTLY as-is
2. Keep ALL timestamp lines (format "HH:MM:SS,mmm --> HH:MM:SS,mmm") EXACTLY as-is
3. Keep ALL blank lines EXACTLY as-is — they separate SRT blocks
4. Translate ONLY the text lines (lines that are not integers and not timestamps)
5. Output NOTHING except the translated SRT — no explanations, no notes, no headers

INPUT SRT:
$cleanSrtContent

OUTPUT (translated SRT in $targetLanguageName):''';

    final requestBody = {
      'contents': [
        {
          'role': 'user',
          'parts': [
            {'text': prompt},
          ],
        },
      ],
      'generationConfig': {
        'temperature': 0.2, // Low temperature for accurate translation
        'topP': 0.9,
        'maxOutputTokens': 8192,
        'candidateCount': 1,
      },
    };

    final response = await _dio.post(
      endpoint,
      data: requestBody,
      options: Options(headers: {'Authorization': 'Bearer $accessToken'}),
    );

    return _parseResponse(response.data);
  }
}
