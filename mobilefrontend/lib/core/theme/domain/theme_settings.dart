import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:vaps_erp/core/theme/domain/used_theme.dart';

@immutable
class ThemeSettings with Diagnosticable {
  final bool useMaterial3;
  final ThemeMode themeMode;
  final UsedTheme usedTheme;
  final double textScaleFactor;

  const ThemeSettings({
    required this.useMaterial3,
    required this.themeMode,
    required this.usedTheme,
    required this.textScaleFactor,
  });

  SystemUiOverlayStyle resolvedSystemUiOverlayStyle() {
    final Brightness brightness = switch (themeMode) {
      ThemeMode.light => Brightness.light,
      ThemeMode.dark => Brightness.dark,
      ThemeMode.system =>
        WidgetsBinding.instance.platformDispatcher.platformBrightness,
    };
    return switch (brightness) {
      Brightness.light => SystemUiOverlayStyle.dark,
      Brightness.dark => SystemUiOverlayStyle.light,
    };
  }

  SystemUiOverlayStyle statusBarOverlayStyle() {
    return SystemUiOverlayStyle(
      statusBarIconBrightness: themeMode == ThemeMode.dark
          ? Brightness.light
          : Brightness.dark,
      statusBarBrightness: themeMode == ThemeMode.dark
          ? Brightness.dark
          : Brightness.light,
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty<bool>('useMaterial3', useMaterial3));
    properties.add(EnumProperty<ThemeMode>('themeMode', themeMode));
    properties.add(EnumProperty<UsedTheme>('usedTheme', usedTheme));
    properties.add(DoubleProperty('textScaleFactor', textScaleFactor));
  }

  ThemeSettings copyWith({
    bool? useMaterial3,
    ThemeMode? themeMode,
    UsedTheme? usedTheme,
    double? textScaleFactor,
  }) {
    return ThemeSettings(
      useMaterial3: useMaterial3 ?? this.useMaterial3,
      themeMode: themeMode ?? this.themeMode,
      usedTheme: usedTheme ?? this.usedTheme,
      textScaleFactor: textScaleFactor ?? this.textScaleFactor,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other.runtimeType != runtimeType) return false;
    return other is ThemeSettings &&
        other.useMaterial3 == useMaterial3 &&
        other.themeMode == themeMode &&
        other.usedTheme == usedTheme &&
        other.textScaleFactor == textScaleFactor;
  }

  @override
  int get hashCode => Object.hashAll(<Object?>[
    useMaterial3.hashCode,
    themeMode.hashCode,
    usedTheme.hashCode,
    textScaleFactor.hashCode,
  ]);
}
