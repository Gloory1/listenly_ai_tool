/// A data class representing translated lesson metadata and subtitles.
class TranslatedContent {
  final String title;
  final String subtitle;
  final String srt;

  TranslatedContent({
    required this.title,
    required this.subtitle,
    required this.srt,
  });

  Map<String, String> toJson() => {
    'title': title,
    'subtitle': subtitle,
    'srt': srt,
  };

  factory TranslatedContent.fromJson(Map<String, dynamic> json) => TranslatedContent(
    title: json['title'] ?? '',
    subtitle: json['subtitle'] ?? '',
    srt: json['srt'] ?? '',
  );
}
