import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:vaps_erp/core/theme/extensions/module_icon_colors_extension.dart';

enum _PopupAlertType {
  error,
  warning;

  Widget buildIcon(ThemeData theme) => switch (this) {
    error => DecoratedBox(
      decoration: BoxDecoration(
        color: theme.colorScheme.errorContainer,
        shape: BoxShape.circle,
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Icon(
          Icons.error_outline,
          color: theme.colorScheme.error,
          size: 34,
        ),
      ),
    ),

    warning => DecoratedBox(
      decoration: BoxDecoration(
        color: theme.extension<BrandColors>()!.darkYellow.withValues(
          alpha: 0.2,
        ),
        shape: BoxShape.circle,
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Icon(
          Icons.warning_amber_outlined,
          color: theme.extension<BrandColors>()!.darkYellow,
          size: 34,
        ),
      ),
    ),
  };
}

class PopupAlert extends StatelessWidget {
  const PopupAlert.error({
    super.key,
    required this.title,
    required this.text,
  }) : type = _PopupAlertType.error;

  const PopupAlert.warn({
    super.key,
    required this.title,
    required this.text,
  }) : type = _PopupAlertType.warning;

  final String title;
  final Widget text;
  // ignore: library_private_types_in_public_api
  final _PopupAlertType type;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Material(
      type: MaterialType.transparency,
      child: SafeArea(
        top: false,
        child: Align(
          alignment: Alignment.bottomCenter,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: theme.dialogTheme.backgroundColor,
                borderRadius: BorderRadius.circular(20),
              ),
              child: SizedBox(
                height: 330,
                width: double.infinity,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      type.buildIcon(theme),
                      const SizedBox(height: 14),
                      Text(
                        title,
                        textAlign: TextAlign.center,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Expanded(
                        child: Center(
                          child: SingleChildScrollView(child: text),
                        ),
                      ),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton(
                          onPressed: () => context.pop(),
                          child: const Text('OK'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
