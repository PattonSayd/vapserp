import 'package:flutter/material.dart';

abstract class MosqueCyanScheme {
  const MosqueCyanScheme._();

  static final ColorScheme light = ColorScheme.fromSeed(
    brightness: Brightness.light,
    seedColor: const Color(0xFF006876),
    surface: Colors.white,
  );

  static final ColorScheme dark = ColorScheme.fromSeed(
    brightness: Brightness.dark,
    seedColor: const Color(0xFF44D8F1),
  );
}
