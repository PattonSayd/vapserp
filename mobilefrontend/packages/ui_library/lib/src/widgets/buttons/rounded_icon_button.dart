import 'package:flutter/material.dart';

enum IconButtonType {
  doneButton,
  backButton,
  closeButton;

  ValueKey<IconButtonType> get key => ValueKey<IconButtonType>(this);
}

class RoundedIconButton extends StatelessWidget {
  const RoundedIconButton({
    super.key,
    required this.icon,
    required this.buttonType,
    this.enableElevation = true,
    this.onPressed,
    this.tooltip,
    this.backgroundColor,
    this.foregroundColor,
    this.elevationColor,
    this.heroTag,
  });

  final Widget icon;
  final IconButtonType buttonType;
  final bool enableElevation;
  final VoidCallback? onPressed;
  final String? tooltip;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final Color? elevationColor;
  final String? heroTag;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isLight = theme.brightness == Brightness.light;

    Widget button = IconButton(
      key: buttonType.key,
      icon: FittedBox(child: icon),
      style: IconButton.styleFrom(
        shape: const CircleBorder(),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        backgroundColor: backgroundColor ?? theme.colorScheme.surfaceBright,
      ),
      color:
          foregroundColor ??
          theme.colorScheme.onSecondaryContainer.withValues(alpha: .8),
      tooltip: tooltip ?? _defaultTooltip(context),
      onPressed: onPressed ?? () => _defaultAction(context),
    );

    if (enableElevation) {
      button = Padding(
        padding: const EdgeInsets.all(8.0),
        child: DecoratedBox(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color:
                    elevationColor ??
                    theme.colorScheme.shadow.withValues(
                      alpha: isLight ? .1 : 0.45,
                    ),
                blurRadius: 6,
              ),
            ],
          ),
          child: button,
        ),
      );
    }

    // Добавляем Hero
    button = Hero(
      tag: buttonType.name,
      child: button,
    );

    return button;
  }

  String _defaultTooltip(BuildContext context) {
    switch (buttonType) {
      case IconButtonType.doneButton:
        return MaterialLocalizations.of(context).saveButtonLabel;
      case IconButtonType.backButton:
      case IconButtonType.closeButton:
        return MaterialLocalizations.of(context).closeButtonTooltip;
    }
  }

  void _defaultAction(BuildContext context) {
    switch (buttonType) {
      case IconButtonType.doneButton:
      case IconButtonType.backButton:
      case IconButtonType.closeButton:
        Navigator.of(context).pop();
    }
  }
}
