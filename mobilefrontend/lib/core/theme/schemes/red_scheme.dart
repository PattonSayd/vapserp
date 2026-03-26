import 'package:flutter/material.dart';

abstract class RedScheme {
  const RedScheme._();

  static final light = ColorScheme.fromSeed(
    seedColor: Colors.red,
    brightness: Brightness.light,
    primary: Colors.red[700],
    surface: const Color(0xFFFFFFFF),
  );

  static final dark = ColorScheme.fromSeed(
    seedColor: Colors.red[600]!,
    brightness: Brightness.dark,
    primary: Colors.red[400],
    surface: const Color(0xFF191B23),
  );
}
