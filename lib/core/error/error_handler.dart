import 'package:dio/dio.dart';
import 'failures.dart';

class ErrorHandler {
  static Failure handle(dynamic error) {
    if (error is Failure) return error;

    if (error is DioException) {
      return _handleDioError(error);
    }

    if (error.toString().contains('IsarError')) {
      return DatabaseFailure('Database operation failed', error);
    }

    // Add more specific mappings here (e.g., Supabase, etc.)

    return UnexpectedFailure(error.toString(), error);
  }

  static Failure _handleDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const ServerFailure('Connection timed out. Please check your internet.');
      case DioExceptionType.badResponse:
        final statusCode = error.response?.statusCode;
        final message = error.response?.data?['message'] ?? 'Server error ($statusCode)';
        return ServerFailure(message, error);
      case DioExceptionType.cancel:
        // The ApiClient interceptor rejects with a descriptive message (e.g. "Supabase URL not configured")
        // Surface that message directly instead of the generic "cancelled" text.
        final cancelMsg = error.error?.toString() ?? error.message ?? 'Request was cancelled';
        return ServerFailure(cancelMsg);
      default:
        final msg = error.message ?? error.error?.toString() ?? 'Unknown network error';
        return ServerFailure('Network error: $msg', error);
    }
  }
}
