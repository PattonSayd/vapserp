import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class HighlightedText extends StatelessWidget {
  final String text;
  final List<String> highlights;
  final void Function(String word)? onTapWord;
  final TextStyle? defaultStyle;
  final TextStyle? highlightStyle;
  final TextAlign textAlign;

  const HighlightedText({
    super.key,
    required this.text,
    required this.highlights,
    required this.onTapWord,
    this.defaultStyle,
    this.highlightStyle,
    this.textAlign = TextAlign.start,
  });

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final TextScaler textScaler = MediaQuery.textScalerOf(context);
    return _highlightedText(
      text: text,
      highlights: highlights,
      onTapWord: onTapWord ?? (word) {},
      defaultSyle: defaultStyle ?? theme.textTheme.bodyMedium,
      highlightStyle:
          highlightStyle ??
          theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.primary,
          ),
      textAlign: textAlign,
      textScaler: textScaler,
    );
  }
}

RichText _highlightedText({
  required String text,
  required List<String> highlights,
  required void Function(String word) onTapWord,
  TextStyle? defaultSyle,
  TextStyle? highlightStyle,
  TextAlign textAlign = TextAlign.start,
  TextScaler textScaler = TextScaler.noScaling,
}) {
  final pattern = highlights.map(RegExp.escape).join('|');
  final regex = RegExp(pattern, caseSensitive: false);

  final spans = <TextSpan>[];
  int currentIndex = 0;

  for (final match in regex.allMatches(text)) {
    if (match.start > currentIndex) {
      spans.add(
        TextSpan(
          text: text.substring(currentIndex, match.start),
          style: defaultSyle,
        ),
      );
    }

    final matchedText = match.group(0)!;

    spans.add(
      TextSpan(
        text: matchedText,
        style: highlightStyle,
        recognizer: TapGestureRecognizer()
          ..onTap = () => onTapWord(matchedText),
      ),
    );

    currentIndex = match.end;
  }

  if (currentIndex < text.length) {
    spans.add(
      TextSpan(
        text: text.substring(currentIndex),
        style: defaultSyle,
      ),
    );
  }

  return RichText(
    textAlign: textAlign,
    textScaler: textScaler,
    text: TextSpan(children: spans),
  );
}
