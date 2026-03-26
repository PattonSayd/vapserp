import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/features/product_catalog/product_catalog_views.dart';
import 'package:vaps_erp/features/settings/presentation/providers/settings_entry.dart';
import 'package:vaps_erp/core/theme/domain/used_theme.dart';

class Settings {
  /// Default values for settings
  static const ThemeMode _themeMode = ThemeMode.system;
  static const bool _useMaterial3 = true;
  static const UsedTheme _usedTheme = UsedTheme.vaps;
  static final _locale = PlatformDispatcher.instance.locale;
  static const double _textScaleFactor = 1.0;
  static const ProductViewMode _productViewMode = ProductViewMode.compact;

  /// Initializes the settings providers.
  static void init(Ref ref) {
    ref.read(themeModeProvider.notifier).init();
    ref.read(useMaterial3Provider.notifier).init();
    ref.read(usedThemeProvider.notifier).init();
    ref.read(localeProvider.notifier).init();
    ref.read(textScaleFactorProvider.notifier).init();
  }

  /// Resets the settings to their default values.
  static reset(WidgetRef ref) {
    ref.read(themeModeProvider.notifier).reset();
    // ref.read(useMaterial3Provider.notifier).reset();
    ref.read(usedThemeProvider.notifier).reset();
    ref.read(textScaleFactorProvider.notifier).reset();
  }

  /// Key for the useMaterial3 setting.
  static const String _keyUseMaterial3 = 'useMaterial3';

  /// Default value is true [_useMaterial3]
  static final useMaterial3Provider =
      NotifierProvider<SettingsEntry<bool>, bool>(
        () {
          return SettingsEntry<bool>(
            defaultValue: _useMaterial3,
            key: _keyUseMaterial3,
          );
        },
        name: '${_keyUseMaterial3}Provider',
      );

  /// Key for the themeMode setting.
  static const String _keyThemeMode = 'themeMode';

  /// Default value is ThemeMode.system [_themeMode]
  static final themeModeProvider = NotifierProvider<SettingsEntry<int>, int>(
    () {
      return SettingsEntry<int>(
        defaultValue: _themeMode.index,
        key: _keyThemeMode,
      );
    },
    name: '${_keyThemeMode}Provider',
  );

  /// Key for the usedTheme setting.
  static const String _keyUsedTheme = 'usedTheme';

  /// Default value is UsedTheme.vaps [_usedTheme]
  static final usedThemeProvider = NotifierProvider<SettingsEntry<int>, int>(
    () {
      return SettingsEntry<int>(
        defaultValue: _usedTheme.index,
        key: _keyUsedTheme,
      );
    },
    name: '${_keyUsedTheme}Provider',
  );

  /// Key for the locale setting.
  static const String _keyLocale = 'locale';

  /// Default value is the current locale [_locale]
  static final localeProvider = NotifierProvider<SettingsEntry<String>, String>(
    () {
      return SettingsEntry<String>(
        defaultValue: _locale.languageCode,
        key: _keyLocale,
      );
    },
    name: '${_keyLocale}Provider',
  );

  /// Key for the textScaleFactor setting.
  static const String _keyTextScaleFactor = 'textScaleFactor';

  /// Default value is the current locale [_locale]
  static final textScaleFactorProvider =
      NotifierProvider<SettingsEntry<double>, double>(
        () {
          return SettingsEntry<double>(
            defaultValue: _textScaleFactor,
            key: _keyTextScaleFactor,
          );
        },
        name: '${_keyTextScaleFactor}Provider',
      );

  /// Key for the productViewMode setting.
  static const String _keyProductViewMode = 'productViewMode';

  /// Default value is ProductViewMode.compact [_productViewMode]
  static final productViewModeProvider =
      NotifierProvider<SettingsEntry<int>, int>(
        () {
          return SettingsEntry<int>(
            defaultValue: _productViewMode.index,
            key: _keyProductViewMode,
          );
        },
        name: '${_keyProductViewMode}Provider',
      );
}
