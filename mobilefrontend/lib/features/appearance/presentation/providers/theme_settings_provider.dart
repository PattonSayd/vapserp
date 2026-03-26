import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/core/theme/domain/theme_settings.dart';
import 'package:vaps_erp/core/theme/domain/used_theme.dart';
import 'package:vaps_erp/features/settings/data/settings.dart';

final themeSettingsProvider = Provider<ThemeSettings>((ref) {
  return ThemeSettings(
    useMaterial3: ref.watch(Settings.useMaterial3Provider),
    themeMode: ThemeMode.values[ref.watch(Settings.themeModeProvider)],
    usedTheme: UsedTheme.fromIndex(ref.watch(Settings.usedThemeProvider)),
    textScaleFactor: ref.watch(Settings.textScaleFactorProvider),
  );
}, name: 'ThemeSettingsProvider');
