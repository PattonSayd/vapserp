import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

Widget cupertinoFullscreenDialogTransition(
  BuildContext context,
  Animation<double> animation,
  Animation<double> secondaryAnimation,
  Widget child,
) {
  return CupertinoFullscreenDialogTransition(
    primaryRouteAnimation: animation,
    secondaryRouteAnimation: secondaryAnimation,
    linearTransition: true,
    child: child,
  );
}
