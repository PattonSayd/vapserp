import 'dart:async';

import 'package:flutter/material.dart';

abstract class PreferenceNotifier<T> extends ValueNotifier<T> {
  PreferenceNotifier({
    required this.key,
    required this.title,
    required T value,
    this.icon,
  }) : super(value);

  final String key;
  final String title;
  final IconData? icon;

  FutureOr<void> change();
}
