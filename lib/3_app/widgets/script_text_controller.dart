import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../state/script_signals.dart';

class ScriptTextController extends TextEditingController {
  @override
  TextSpan buildTextSpan({
    required BuildContext context,
    TextStyle? style,
    required bool withComposing,
  }) {
    final List<TextSpan> children = [];
    final textContent = text;

    if (textContent.isEmpty) {
      return TextSpan(style: style, text: textContent);
    }

    // Process line by line to apply line-level background colors
    final lines = textContent.split('\n');

    for (int i = 0; i < lines.length; i++) {
      final lineText = lines[i];
      final status = scriptState.getLineStatus(lineText);

      // Determine background color based on status
      Color? lineBgColor;
      TextStyle currentLineStyle = style ?? const TextStyle();
      
      if (lineText.trim().isNotEmpty) {
        switch (status) {
          case LineStatus.correct:
            lineBgColor = AppTheme.primaryColor.withAlpha(20);
            break;
          case LineStatus.warning:
            // Warnings are now Errors as per your request
            lineBgColor = Colors.red.shade900;
            currentLineStyle = currentLineStyle.copyWith(color: Colors.white);
            break;
          case LineStatus.error:
            // VIBRANT, BOLD RED for errors - Impossible to miss
            lineBgColor = Colors.red.shade700;
            currentLineStyle = currentLineStyle.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            );
            break;
        }
      }

      // Inside each line, apply syntax highlighting
      final combinedRegex = RegExp(
        r'(^[^:\n]+:)|(\[[^\]\n]+\])',
        multiLine: false,
      );

      int lastPos = 0;
      final matches = combinedRegex.allMatches(lineText);

      for (final match in matches) {
        // Text before the match
        if (match.start > lastPos) {
          children.add(TextSpan(
            text: lineText.substring(lastPos, match.start),
            style: currentLineStyle.copyWith(backgroundColor: lineBgColor),
          ));
        }

        final matchText = match.group(0)!;
        if (match.group(1) != null) {
          // Speaker: part
          children.add(TextSpan(
            text: matchText,
            style: currentLineStyle.copyWith(
              color: status == LineStatus.error ? Colors.white : AppTheme.primaryColor,
              fontWeight: FontWeight.bold,
              backgroundColor: lineBgColor,
            ),
          ));
        } else if (match.group(2) != null) {
          // [emotion] part
          children.add(TextSpan(
            text: matchText,
            style: currentLineStyle.copyWith(
              color: status == LineStatus.error ? Colors.white : const Color(0xFFFBBF24),
              fontWeight: FontWeight.bold,
              backgroundColor: lineBgColor != null 
                ? Color.alphaBlend(const Color(0xFFFBBF24).withAlpha(40), lineBgColor)
                : const Color(0xFFFBBF24).withAlpha(40),
            ),
          ));
        }
        lastPos = match.end;
      }

      // Remaining text in line
      if (lastPos < lineText.length) {
        children.add(TextSpan(
          text: lineText.substring(lastPos),
          style: currentLineStyle.copyWith(backgroundColor: lineBgColor),
        ));
      }

      // Add newline
      if (i < lines.length - 1) {
        children.add(const TextSpan(text: '\n'));
      }
    }

    return TextSpan(style: style, children: children);
  }
}
