import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:vaps_erp/core/utils/logger/logger.dart';
import 'package:vaps_erp/generated/l10n.dart';

final _debug = !kReleaseMode && true;
final _logger = devlog(tag: 'locale');

extension AppLocalizationDelegateX on AppLocalizationDelegate {
  Iterable<LocalizationsDelegate<dynamic>> get localizationsDelegates => [
    S.delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
  ];

  /// Resolves the appropriate app locale based on the device's locale.
  ///
  /// Here we check if the provided locale is supported by the app's localization system.
  /// - If supported — we use it as is.
  /// - Example: if `'uk'` (Ukrainian) is not supported, we could fallback to `'ru'` (Russian),
  ///   since it's a more familiar or similar language for many users.
  /// - For all other unsupported cases, we default to `'en'` (English).
  ///
  /// This ensures that the app always uses a known, supported locale even if the device locale
  /// is not directly supported by the app.
  Locale localeResolution(Locale? locale, Iterable<Locale> supportedLocales) {
    if (_debug) {
      _logger.info('Locale: $locale, supportedLocales: $supportedLocales');
    }

    final isSupported = S.delegate.isSupported(locale!);

    if (isSupported) {
      return locale;
    }

    return supportedLocales.first;
  }
}
