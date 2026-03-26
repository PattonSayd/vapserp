import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

abstract class _TextLinkBase extends StatelessWidget {
  final String prefixText;
  final String actionText;
  final TextStyle? prefixStyle;
  final TextStyle? actionStyle;
  final VoidCallback? recognizerTap;

  const _TextLinkBase({
    super.key,
    required this.prefixText,
    required this.actionText,
    this.prefixStyle,
    this.actionStyle,
    this.recognizerTap,
  });

  Widget? wrap(Widget child);

  @override
  Widget build(BuildContext context) {
    final TextStyle defaultStyle = DefaultTextStyle.of(context).style;
    final TextScaler textScaler = MediaQuery.textScalerOf(context);

    final theme = Theme.of(context);

    final actionSpan = TextSpan(
      text: actionText,
      style:
          actionStyle ??
          defaultStyle.copyWith(
            color: theme.colorScheme.primary,
            fontWeight: FontWeight.bold,
          ),
      recognizer: recognizerTap != null
          ? (TapGestureRecognizer()..onTap = recognizerTap)
          : null,
    );

    final prefixSpan = TextSpan(
      text: '$prefixText ',
      style: prefixStyle ?? defaultStyle,
    );

    final content = RichText(
      textScaler: textScaler,
      text: TextSpan(
        style: defaultStyle,
        children: [
          prefixSpan,
          actionSpan,
        ],
      ),
    );

    return wrap.call(content) ?? content;
  }
}

class TextLinkButton extends _TextLinkBase {
  const TextLinkButton({
    super.key,
    required super.prefixText,
    required super.actionText,
    super.prefixStyle,
    super.actionStyle,
    required this.onTap,
  });

  final VoidCallback onTap;

  @override
  Widget? wrap(Widget child) {
    return TextButton(
      onPressed: onTap,
      style: TextButton.styleFrom(
        minimumSize: Size.zero,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
      child: child,
    );
  }
}

class TextLinkInline extends _TextLinkBase {
  const TextLinkInline({
    super.key,
    required super.prefixText,
    required super.actionText,
    super.prefixStyle,
    super.actionStyle,
    this.alignment = MainAxisAlignment.center,
    required super.recognizerTap,
  });

  final MainAxisAlignment alignment;

  @override
  Widget? wrap(Widget child) {
    return Row(
      mainAxisAlignment: alignment,
      children: [Flexible(child: child)],
    );
  }
}
