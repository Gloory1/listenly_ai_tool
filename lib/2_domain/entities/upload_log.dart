enum UploadLogStatus { success, failed, ongoing }

class UploadLog {
  final String id;
  final String lessonTitle;
  final int localDraftId;
  final int? supabaseLessonId;
  final DateTime timestamp;
  final UploadLogStatus status;
  final String? message;
  final double progress;

  UploadLog({
    required this.id,
    required this.lessonTitle,
    required this.localDraftId,
    this.supabaseLessonId,
    required this.timestamp,
    required this.status,
    this.message,
    this.progress = 0.0,
  });
}
