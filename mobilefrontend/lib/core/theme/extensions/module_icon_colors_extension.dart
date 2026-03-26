import 'package:flutter/material.dart';
import 'package:vaps_erp/core/theme/tokens/app_colors.dart';

class BrandColors extends ThemeExtension<BrandColors> {
  final Color purple;
  final Color darkYellow;
  final Color blue;
  final Color red;
  final Color green;
  final Color grey;

  const BrandColors({
    required this.purple,
    required this.darkYellow,
    required this.blue,
    required this.red,
    required this.green,
    required this.grey,
  });

  factory BrandColors.fromScheme(ColorScheme s) {
    return BrandColors(
      purple: s.primary,
      darkYellow: s.secondary,
      blue: s.tertiary,
      red: s.error,
      green: s.surfaceTint,
      grey: s.onSurfaceVariant,
    );
  }

  factory BrandColors.make(ColorScheme scheme) {
    if (scheme.brightness == Brightness.light) {
      return light;
    } else {
      return dark;
    }
  }

  static const BrandColors light = BrandColors(
    purple: AppColors.purpleLight,
    darkYellow: AppColors.darkYellowLight,
    blue: AppColors.blueLight,
    red: AppColors.redLight,
    green: AppColors.greenLight,
    grey: AppColors.greyLight,
  );

  static const BrandColors dark = BrandColors(
    purple: AppColors.purpleDark,
    darkYellow: AppColors.darkYellowDark,
    blue: AppColors.blueDark,
    red: AppColors.redDark,
    green: AppColors.greenIconDark,
    grey: AppColors.greyDark,
  );

  @override
  BrandColors copyWith({
    Color? purple,
    Color? darkYellow,
    Color? blue,
    Color? red,
    Color? green,
    Color? grey,
  }) {
    return BrandColors(
      purple: purple ?? this.purple,
      darkYellow: darkYellow ?? this.darkYellow,
      blue: blue ?? this.blue,
      red: red ?? this.red,
      green: green ?? this.green,
      grey: grey ?? this.grey,
    );
  }

  @override
  BrandColors lerp(
    ThemeExtension<BrandColors>? other,
    double t,
  ) {
    if (other is! BrandColors) return this;
    return BrandColors(
      purple: Color.lerp(purple, other.purple, t)!,
      darkYellow: Color.lerp(darkYellow, other.darkYellow, t)!,
      blue: Color.lerp(
        blue,
        other.blue,
        t,
      )!,
      red: Color.lerp(
        red,
        other.red,
        t,
      )!,
      green: Color.lerp(
        green,
        other.green,
        t,
      )!,
      grey: Color.lerp(grey, other.grey, t)!,
    );
  }
}
