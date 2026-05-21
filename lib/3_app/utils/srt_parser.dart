/// A single timed subtitle entry parsed from an SRT file.
class SrtEntry {
  final int index;
  final Duration start;
  final Duration end;

  /// Full raw text line, e.g. "Sara: Hello there!"
  final String rawText;

  /// Speaker name stripped from the "Name: text" format. Null if no colon prefix.
  final String? speakerName;

  /// The spoken text with the speaker prefix removed.
  final String spokenText;

  const SrtEntry({
    required this.index,
    required this.start,
    required this.end,
    required this.rawText,
    this.speakerName,
    required this.spokenText,
  });

  /// Whether this entry is the active subtitle at [position].
  bool isActiveAt(Duration position) => position >= start && position < end;
}

/// Parses SRT subtitle content and provides binary-search-based active entry lookup.
class SrtParser {
  /// Parses an SRT string into an ordered list of [SrtEntry] objects.
  static List<SrtEntry> parse(String srtContent) {
    final entries = <SrtEntry>[];
    // Split on blank lines (one or more) between blocks
    final blocks = srtContent.trim().split(RegExp(r'\n\s*\n'));

    for (final block in blocks) {
      final lines = block.trim().split('\n');
      if (lines.length < 3) continue;

      final index = int.tryParse(lines[0].trim());
      if (index == null) continue;

      final timeParts = lines[1].split('-->');
      if (timeParts.length != 2) continue;

      final start = _parseTimestamp(timeParts[0].trim());
      final end = _parseTimestamp(timeParts[1].trim());
      if (start == null || end == null) continue;

      final rawText = lines.sublist(2).join(' ').trim();

      // Extract "Speaker: spoken text" pattern
      String? speakerName;
      String spokenText = rawText;
      final colonIdx = rawText.indexOf(':');
      if (colonIdx > 0 && colonIdx < 40) {
        speakerName = rawText.substring(0, colonIdx).trim();
        spokenText = rawText.substring(colonIdx + 1).trim();
      }

      // Strip emotion tags [like this] from spokenText
      spokenText = spokenText
          .replaceAll(RegExp(r'\[[^\]]*\]'), '')
          .replaceAll(RegExp(r'\s+'), ' ')
          .trim();

      entries.add(SrtEntry(
        index: index,
        start: start,
        end: end,
        rawText: rawText,
        speakerName: speakerName,
        spokenText: spokenText,
      ));
    }

    return entries;
  }

  /// Binary search — O(log n) — for the active [SrtEntry] at [position].
  /// Returns null if no entry covers the current position (e.g., during silence padding).
  static SrtEntry? findActiveEntry(List<SrtEntry> entries, Duration position) {
    int low = 0;
    int high = entries.length - 1;

    while (low <= high) {
      final mid = (low + high) ~/ 2;
      final entry = entries[mid];

      if (position < entry.start) {
        high = mid - 1;
      } else if (position >= entry.end) {
        low = mid + 1;
      } else {
        return entry; // Position is within this entry's range
      }
    }
    return null;
  }

  /// Parses "HH:MM:SS,mmm" SRT timestamp format into a [Duration].
  static Duration? _parseTimestamp(String ts) {
    try {
      final parts = ts.split(':');
      if (parts.length != 3) return null;
      final hours = int.parse(parts[0]);
      final minutes = int.parse(parts[1]);
      final secMs = parts[2].split(',');
      if (secMs.length != 2) return null;
      return Duration(
        hours: hours,
        minutes: minutes,
        seconds: int.parse(secMs[0]),
        milliseconds: int.parse(secMs[1]),
      );
    } catch (_) {
      return null;
    }
  }
}
