class AppException implements Exception {
  final String message;
  final String? code;

  AppException(this.message, {this.code});

  @override
  String toString() => 'AppException: $message ${code != null ? "($code)" : ""}';
}

class ApiKeyMissingException extends AppException {
  ApiKeyMissingException() : super('Gemini API Key is missing. Please set it in Settings.');
}

class GeminiApiException extends AppException {
  GeminiApiException(super.message, {super.code});
}
