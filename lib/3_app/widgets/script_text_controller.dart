import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';

class ScriptTextController extends TextEditingController {
  @override
  TextSpan buildTextSpan({
    required BuildContext context,
    TextStyle? style,
    required bool withComposing,
  }) {
    final List<TextSpan> children = [];
    final textContent = text;

    // 1. Line-based processing
    final lines = textContent.split('\n');

    for (int i = 0; i < lines.length; i++) {
      final line = lines[i];
      
      // Look for the first colon to identify speaker
      final colonIndex = line.indexOf(':');
      
      String lineRemainder = line;

      if (colonIndex != -1) {
        final speakerPart = line.substring(0, colonIndex + 1);
        children.add(TextSpan(
          text: speakerPart,
          style: style?.copyWith(
            color: AppTheme.primaryColor, 
            fontWeight: FontWeight.bold,
          ),
        ));
        lineRemainder = line.substring(colonIndex + 1);
      }

      // 2. Parse emotions globally in the remainder of the line
      // This handles [emotion] tags anywhere in the text
      final emotionRegex = RegExp(r'\[([^\]]+)\]');
      int lastPos = 0;
      
      final matches = emotionRegex.allMatches(lineRemainder);
      
      for (final match in matches) {
        // Text before the emotion tag
        if (match.start > lastPos) {
          children.add(TextSpan(
            text: lineRemainder.substring(lastPos, match.start),
            style: style,
          ));
        }

        final emotionText = match.group(0)!;
        final content = match.group(1)!;
        
        // English/Voice logic check
        final bool isValid = RegExp(r'^[a-zA-Z\s\p{P}]+$', unicode: true).hasMatch(content);

        children.add(TextSpan(
          text: emotionText,
          style: style?.copyWith(
            color: isValid ? const Color(0xFFFBBF24) : Colors.redAccent, // Amber for valid tags
            fontWeight: FontWeight.bold,
            backgroundColor: isValid ? const Color(0xFFFBBF24).withAlpha(30) : Colors.redAccent.withAlpha(30),
          ),
        ));

        lastPos = match.end;
      }

      // Remaining text in line
      if (lastPos < lineRemainder.length) {
        children.add(TextSpan(
          text: lineRemainder.substring(lastPos),
          style: style,
        ));
      }

      // Add newline back (except for the very last line)
      if (i < lines.length - 1) {
        children.add(const TextSpan(text: '\n'));
      }
    }

    return TextSpan(style: style, children: children);
  }
}
