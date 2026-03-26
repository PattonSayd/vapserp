import 'package:flutter/material.dart';

/// Extension for [ValueNotifier].
extension ValueNotifierX<T> on ValueNotifier<T> {
  /// Change value.
  void emit(T value) {
    this.value = value;
  }
}
