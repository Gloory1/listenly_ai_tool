
class AppMetadata {
  final List<AppLanguage> learningLanguages;
  final List<AppLanguage> displayLanguages;
  final List<AppGenre> genres;
  final List<AppLevel> levels;
  final List<String> lessonTypes;

  AppMetadata({
    required this.learningLanguages,
    required this.displayLanguages,
    required this.genres,
    required this.levels,
    required this.lessonTypes,
  });

  factory AppMetadata.fromJson(Map<String, dynamic> json) {
    return AppMetadata(
      learningLanguages: (json['learning_languages'] as List? ?? [])
          .map((e) => AppLanguage.fromJson(e as Map<String, dynamic>))
          .toList(),
      displayLanguages: (json['display_languages'] as List? ?? [])
          .map((e) => AppLanguage.fromJson(e as Map<String, dynamic>))
          .toList(),
      genres: (json['genres'] as List? ?? [])
          .map((e) => AppGenre.fromJson(e as Map<String, dynamic>))
          .toList(),
      levels: (json['levels'] as List? ?? [])
          .map((e) => AppLevel.fromJson(e as Map<String, dynamic>))
          .toList(),
      lessonTypes: (json['lesson_types'] as List? ?? [])
          .map((e) => ((e as Map<String, dynamic>)['type_name'] as String? ?? ''))
          .where((s) => s.isNotEmpty)
          .toList(),
    );
  }
}

class AppLanguage {
  final int id;
  final String name;
  final String code;

  AppLanguage({required this.id, required this.name, required this.code});

  factory AppLanguage.fromJson(Map<String, dynamic> json) {
    // Try common column name variants
    final name = (json['name'] ?? json['language_name'] ?? json['lang_name'] ?? '')?.toString() ?? '';
    final code = (json['code'] ?? json['language_code'] ?? json['lang_code'] ?? '')?.toString() ?? '';
    return AppLanguage(
      id: (json['id'] as num?)?.toInt() ?? 0,
      name: name,
      code: code,
    );
  }
}

class AppGenre {
  final int id;
  final String name;

  AppGenre({required this.id, required this.name});

  factory AppGenre.fromJson(Map<String, dynamic> json) {
    // Try common column name variants
    final name = (json['genre_name'] ?? json['name'] ?? json['title'] ?? json['label'] ?? '')?.toString() ?? '';
    return AppGenre(
      id: (json['id'] as num?)?.toInt() ?? 0,
      name: name,
    );
  }
}

class AppLevel {
  final int id;
  final String name;

  AppLevel({required this.id, required this.name});

  factory AppLevel.fromJson(Map<String, dynamic> json) {
    // Try common column name variants
    final name = (json['level_name'] ?? json['name'] ?? json['level'] ?? json['label'] ?? json['title'] ?? '')?.toString() ?? '';
    return AppLevel(
      id: (json['id'] as num?)?.toInt() ?? 0,
      name: name,
    );
  }
}
