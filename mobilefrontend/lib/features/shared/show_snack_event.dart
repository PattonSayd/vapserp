import 'package:flutter/material.dart';
import 'package:ui_library/ui_library.dart';

void openSnackBarError(
  BuildContext context, {
  String? title,
  Widget? messageWidget,
  String? message,
  Widget? icon,
  String? routeName,
}) async => openSnackEvent(
  context,
  title: title,
  messageText: message,
  message: messageWidget,
  color: Colors.redAccent,
  icon: icon,
);

void openSnackBarSimple(
  BuildContext context, {
  String? title,
  Widget? messageWidget,
  String? message,
  Widget? icon,
  String? routeName,
}) async => openSnackEvent(
  context,
  title: title,
  messageText: message,
  message: messageWidget,
  color: Colors.blueGrey,
  icon: icon,
);

void openSnackEventSuccess(
  BuildContext context, {
  String? title,
  String? messageText,
  String? routeName,
}) async => openSnackEvent(
  context,
  title: title,
  message: Row(
    children: [
      Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.green.shade100,
        ),
        padding: const EdgeInsets.all(6),
        child: const Icon(
          Icons.check_rounded,
          color: Colors.green,
          size: 16,
        ),
      ),
      const SizedBox(width: 8),
      Text(messageText ?? 'Success'),
    ],
  ),
  color: Colors.green,
);
