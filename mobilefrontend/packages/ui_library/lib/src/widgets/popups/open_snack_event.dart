import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:another_flushbar/flushbar.dart';

Flushbar? _currentFlushbar;

void openSnackEvent(
  BuildContext context, {
  String? title,
  String? messageText,
  Widget? message,
  Widget? icon,
  Color? color,
  Widget? mainButton,
  Duration? duration,
  String? routeName,
}) async {
  if (_currentFlushbar?.isAppearing() ?? false) return;

  _currentFlushbar?.dismiss();
  _currentFlushbar = Flushbar(
    routeColor: Colors.blue,
    routeBlur: 30,
    boxShadows: const [
      BoxShadow(
        color: Color(0x14000000),
        blurRadius: 10.0,
        offset: Offset(0, 2.0),
        spreadRadius: 0,
      ),
    ],
    backgroundColor: Colors.white,
    animationDuration: Durations.extralong2,
    title: title,
    titleColor: color ?? Colors.black87,
    // forwardAnimationCurve: Curves.elasticOut,
    messageColor: Colors.black87,
    borderColor: color ?? Colors.black12,
    borderWidth: 1,
    margin: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
    borderRadius: BorderRadius.circular(16),
    message: messageText,
    icon: icon,
    messageText: message,
    messageSize: 14,
    duration: duration ?? const Duration(milliseconds: 1500),
    flushbarPosition: FlushbarPosition.TOP,
    barBlur: 1,
    mainButton: mainButton,
  );

  HapticFeedback.heavyImpact();
  await _currentFlushbar?.show(context);
}
