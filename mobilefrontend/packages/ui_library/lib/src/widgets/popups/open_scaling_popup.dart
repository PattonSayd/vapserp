import 'dart:ui';

import 'package:flutter/material.dart';

Future<T?> openScalePopup<T extends Object?>(
  BuildContext context, {
  required Widget child,
  bool barrierDismissible = true,
}) async {
  return showGeneralDialog<T>(
    context: context,
    barrierLabel: '',
    barrierDismissible: barrierDismissible,
    useRootNavigator: false,
    barrierColor: Colors.black12,
    transitionBuilder: (context, a1, a2, widget) {
      final ThemeData theme = Theme.of(context);
      return Transform.scale(
        scale: a1.value,
        child: PopScope(
          canPop: true,
          child: Opacity(
            opacity: a1.value,
            child: LayoutBuilder(
              builder: (context, constraints) {
                return Center(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0),
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: theme.colorScheme.surface.withValues(
                            alpha: 0.7,
                          ),
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(14.0),
                          child: child,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      );
    },
    pageBuilder:
        (
          BuildContext context,
          Animation<double> animation,
          Animation<double> secondaryAnimation,
        ) => const SizedBox(),
  );
}
