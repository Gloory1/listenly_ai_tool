import '../../2_domain/entities/draft.dart';

class ScriptParser {
  /// Parses raw multiline text into a list of DialogueLine objects.
  /// Format: SpeakerName: [emotion] Spoken text here.
  static List<DialogueLine> parse(String rawText) {
    final lines = rawText.split('\n');
    final List<DialogueLine> dialogueLines = [];

    final RegExp lineRegex = RegExp(r'^([^:\n]+):\s*(?:\[([^\]\n]+)\])?\s*(.*)$');

    for (var i = 0; i < lines.length; i++) {
      final lineText = lines[i].trim();
      if (lineText.isEmpty) continue;

      final match = lineRegex.firstMatch(lineText);
      
      if (match != null) {
        dialogueLines.add(DialogueLine(
          id: 'line_$i', // Or use Uuid().v4()
          characterName: match.group(1)?.trim(),
          emotionModifier: match.group(2)?.trim(),
          text: match.group(3)?.trim(),
        ));
      } else {
        // Fallback if line doesn't match the strict format
        dialogueLines.add(DialogueLine(
          id: 'line_$i',
          text: lineText,
        ));
      }
    }

    return dialogueLines;
  }

  /// Converts a list of DialogueLine objects back to the raw TextPad format.
  static String toRawText(List<DialogueLine> lines) {
    return lines.map((line) {
      final speaker = line.characterName != null ? '${line.characterName}: ' : '';
      final emotion = line.emotionModifier != null ? '[${line.emotionModifier}] ' : '';
      return '$speaker$emotion${line.text ?? ''}';
    }).join('\n');
  }
}
