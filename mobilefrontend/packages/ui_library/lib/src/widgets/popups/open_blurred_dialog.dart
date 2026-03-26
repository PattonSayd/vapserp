import 'dart:ui';

import 'package:flutter/material.dart';

Future<T?> openBlurredDialog<T extends Object?>(
  BuildContext context, {
  required Widget child,
  bool barrierDismissible = true,
  String? barrierLabel,
  Color? barrierColor,
  RouteSettings? routeSettings,
  bool useRootNavigator = false,
}) {
  return showGeneralDialog<T>(
    context: context,
    useRootNavigator: useRootNavigator,
    routeSettings: routeSettings,
    barrierLabel: barrierLabel ?? 'blurred dialog',
    barrierDismissible: barrierDismissible,
    barrierColor:
        barrierColor ??
        DialogTheme.of(context).barrierColor ??
        Theme.of(context).dialogTheme.barrierColor ??
        Colors.black54,
    pageBuilder: (context, animation, secondaryAnimation) {
      return BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
        child: child,
      );
    },
    transitionBuilder: (context, animation, secondaryAnimation, child) {
      final curved = CurvedAnimation(
        parent: animation,
        curve: Curves.easeOutBack,
      );
      return FadeTransition(
        opacity: animation,
        child: ScaleTransition(
          scale: Tween<double>(begin: 0.8, end: 1.0).animate(curved),
          child: child,
        ),
      );
    },
  );
}
