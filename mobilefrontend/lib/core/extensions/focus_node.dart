import 'package:flutter/material.dart';

extension FocusNodeX on FocusNode {
  void delayedRequestFocus(
    BuildContext context, [
    Duration duration = const Duration(milliseconds: 150),
  ]) {
    Future.delayed(duration, () {
      if (context.mounted) {
        FocusScope.of(context).requestFocus(this);
      }
    });
  }
}
