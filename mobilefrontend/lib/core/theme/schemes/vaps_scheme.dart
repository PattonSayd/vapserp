import 'package:flutter/material.dart';

abstract class VapsScheme {
  const VapsScheme._();

  static final ColorScheme light = ColorScheme.fromSeed(
    brightness: Brightness.light,
    seedColor: const Color(0xFF2563EB),
    primary: const Color(0xFF2563EB),
    onPrimary: const Color(0xFFFFFFFF),
    primaryContainer: const Color(0xFFE8EFFD),
    onPrimaryContainer: const Color(0xFF212121),
    secondary: const Color(0xFF7A7F99),
    onSecondary: const Color(0xFFFFFFFF),
    surfaceDim: const Color(0xFFE6EAF3),
    surface: const Color(0xFFf0f1f4), // old <- 0xFFFFFFFF
    onSurface: const Color(0xff191B23),
    surfaceBright: const Color(0xFFFFFFFF), // old <- 0xFFF4F5F8
    surfaceContainerLow: const Color(0xFFF1F4FB),
    surfaceContainer: const Color(0xFFE9EDF7),
    surfaceContainerHigh: const Color(0xFFE3E8F3),
    surfaceContainerHighest: const Color(0xFFDEE3EF),
    onSurfaceVariant: const Color(0xFF7A7F99),
    inverseSurface: const Color(0xFF2E3039),
    onInverseSurface: const Color(0xffF0F0FB),
    outline: const Color(0xFFDCDFEC),
    outlineVariant: const Color(0xFFEFF0F6),
    inversePrimary: const Color(0xFFB3C5FF),
  );

  static final ColorScheme dark = ColorScheme.fromSeed(
    brightness: Brightness.dark,
    seedColor: const Color(0xFF3B82F6),
    primary: const Color.fromARGB(255, 89, 151, 250),
    // primaryContainer: const Color(0xFF004E8E),
    onPrimary: Colors.white,
    surface: const Color(0xFF191B23),
    outline: const Color(0xFF676767),
    outlineVariant: const Color(0xFF878787),
  );
}
