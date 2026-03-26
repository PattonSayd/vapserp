import 'package:flutter/material.dart';
import 'package:vaps_erp/core/theme/schemes/green_scheme.dart';
import 'package:vaps_erp/core/theme/schemes/mosque_cyan_scheme.dart';
import 'package:vaps_erp/core/theme/schemes/red_scheme.dart';
import 'package:vaps_erp/core/theme/schemes/vaps_scheme.dart';

enum UsedTheme {
  vaps(label: 'VAPS Theme', icon: Icons.filter_1),
  green(label: 'Green Theme', icon: Icons.filter_2),
  mosquecyan(label: 'Mosque Cyan Theme', icon: Icons.filter_3),
  seed(label: 'Seed Theme', icon: Icons.filter_4);

  const UsedTheme({required this.label, required this.icon});

  final String label;
  final IconData icon;

  ColorScheme get lightScheme {
    return switch (this) {
      UsedTheme.vaps => VapsScheme.light,
      UsedTheme.green => GreenScheme.light,
      UsedTheme.mosquecyan => MosqueCyanScheme.light,
      UsedTheme.seed => RedScheme.light,
    };
  }

  ColorScheme get darkScheme {
    return switch (this) {
      UsedTheme.vaps => VapsScheme.dark,
      UsedTheme.green => GreenScheme.dark,
      UsedTheme.mosquecyan => MosqueCyanScheme.dark,
      UsedTheme.seed => RedScheme.dark,
    };
  }

  ColorScheme byBrightness(Brightness brightness) {
    return brightness == Brightness.light ? lightScheme : darkScheme;
  }

  ColorScheme byThemeMode(ThemeMode mode, Brightness platformBrightness) {
    return switch (mode) {
      ThemeMode.light => lightScheme,
      ThemeMode.dark => darkScheme,
      ThemeMode.system => byBrightness(platformBrightness),
    };
  }

  /// Restoring the theme by index — very fast, but also fragile.
  ///
  /// I'm using this approach only because:
  /// - The order of enum values is fixed and **must not change**.
  /// - I store the numeric index (e.g., in SharedPreferences), not a string key.
  ///
  /// Important: if I add a new value **before** the existing ones in the future — it will break.
  /// For example, `UsedTheme.values[0]` would point to a different theme.
  ///
  /// So if I ever need a safer option — I should switch to using a string `key`.
  ///
  /// For now, this is the fastest option: index access = O(1).
  static UsedTheme fromIndex(int key) {
    return UsedTheme.values[key];
  }
}
