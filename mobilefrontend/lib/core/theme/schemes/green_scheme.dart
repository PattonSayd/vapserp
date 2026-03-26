import 'package:flutter/material.dart';

abstract class GreenScheme {
  const GreenScheme._();

  static final light = ColorScheme.fromSeed(
    brightness: Brightness.light,
    seedColor: Colors.green,
    surface: Colors.white,
  );

  static final dark = ColorScheme.fromSeed(
    brightness: Brightness.dark,
    seedColor: Colors.green,
  );
}
