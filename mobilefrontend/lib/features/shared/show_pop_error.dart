import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:ui_library/ui_library.dart';

void showPopError(
  BuildContext context, {
  Widget? title,
  required String message,
}) => openBlurredDialog(
  context,
  child: AlertDialog(
    title: title ?? const Text('Error'),
    content: Text(message),
    actions: [
      TextButton(
        onPressed: () => context.pop(),
        child: const Text('OK'),
      ),
    ],
  ),
);
