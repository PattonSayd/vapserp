import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:vaps_erp/core/theme/domain/theme_settings.dart';
import 'package:vaps_erp/core/theme/extensions/module_icon_colors_extension.dart';

abstract class Themes {
  const Themes._();

  static ThemeData use(Brightness brightness, ThemeSettings settings) {
    final scheme = settings.usedTheme.byBrightness(brightness);
    return from(scheme, settings);
  }

  static ThemeData from(ColorScheme scheme, ThemeSettings settings) {
    final bool isLight = scheme.brightness == Brightness.light;

    const VisualDensity visualDensity = VisualDensity.standard;
    return ThemeData(
      fontFamily: 'Roboto',
      useMaterial3: settings.useMaterial3,
      colorScheme: scheme,
      visualDensity: visualDensity,
      typography: Typography.material2021(
        platform: defaultTargetPlatform,
        colorScheme: scheme,
      ),
      splashFactory: NoSplash.splashFactory,
      dividerColor: scheme.outlineVariant,
      primaryColor: scheme.primary,
      primaryColorDark: isLight ? scheme.secondary : scheme.onPrimary,
      primaryColorLight: isLight ? scheme.secondaryContainer : scheme.secondary,
      cardColor: scheme.surfaceBright,
      disabledColor: scheme.onSurface.withValues(alpha: 0.38),
      secondaryHeaderColor: scheme.surface,
      appBarTheme: AppBarTheme(
        elevation: 0,
        scrolledUnderElevation: 3,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: isLight ? scheme.onPrimary : scheme.onSurface,
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
        shadowColor: isLight ? scheme.shadow : scheme.onSurface.withAlpha(100),
        backgroundColor: isLight ? scheme.primary : scheme.surface,
        surfaceTintColor: scheme.primary,
        foregroundColor: isLight ? scheme.onPrimary : scheme.onSurface,
      ),
      drawerTheme: DrawerThemeData(
        backgroundColor: scheme.surface,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: scheme.surfaceBright,
        prefixIconColor: scheme.onSurface,
        helperStyle: TextStyle(color: scheme.primary),
        suffixIconColor: WidgetStateColor.resolveWith((states) {
          if (states.contains(WidgetState.disabled)) {
            return scheme.onSurface.withValues(alpha: 0.38);
          }
          return scheme.onSurface.withValues(alpha: .8);
        }),
        hintStyle: TextStyle(
          color: scheme.onSurface.withValues(alpha: 0.6),
          fontSize: 16,
        ),
        contentPadding: const EdgeInsets.symmetric(
          vertical: 7,
          horizontal: 3,
        ),
        border: UnderlineInputBorder(
          borderRadius: BorderRadius.zero,
          borderSide: BorderSide(
            color: isLight ? scheme.outline : scheme.outlineVariant,
          ),
        ),
        focusedBorder: UnderlineInputBorder(
          borderRadius: BorderRadius.zero,
          borderSide: BorderSide(
            color: scheme.primary,
          ),
        ),
        enabledBorder: UnderlineInputBorder(
          borderRadius: BorderRadius.zero,
          borderSide: BorderSide(
            color: isLight ? scheme.outline : scheme.outlineVariant,
          ),
        ),
        errorBorder: UnderlineInputBorder(
          borderRadius: BorderRadius.zero,
          borderSide: BorderSide(
            color: scheme.error,
          ),
        ),
        focusedErrorBorder: UnderlineInputBorder(
          borderRadius: BorderRadius.zero,
          borderSide: BorderSide(
            color: scheme.error,
          ),
        ),
        disabledBorder: UnderlineInputBorder(
          borderRadius: BorderRadius.zero,
          borderSide: BorderSide(
            color: scheme.outline,
          ),
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          highlightColor: Colors.transparent,
        ),
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          foregroundColor: scheme.onPrimary,
          backgroundColor: scheme.primary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),

      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
          minimumSize: const Size(double.infinity, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(double.infinity, 48),
          side: BorderSide(color: scheme.primary),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),

      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: scheme.primary,
        foregroundColor: scheme.onPrimary,
        disabledElevation: 1,
        elevation: 2,
        iconSize: 28,
        extendedTextStyle: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w700,
        ),
        sizeConstraints: const BoxConstraints.tightFor(width: 62, height: 62),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(50),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: scheme.primary,
        ),
      ),

      navigationBarTheme: NavigationBarThemeData(
        overlayColor: const WidgetStatePropertyAll(Colors.transparent),
        elevation: 1,
        height: 60,
        shadowColor: scheme.shadow,
        backgroundColor: scheme.surfaceBright,
        indicatorColor: Colors.transparent,
        labelBehavior: NavigationDestinationLabelBehavior.onlyShowSelected,
        iconTheme: WidgetStateProperty<IconThemeData>.fromMap({
          WidgetState.selected: IconThemeData(color: scheme.primary),
          WidgetState.any: IconThemeData(color: scheme.onSurfaceVariant),
        }),
        labelTextStyle: WidgetStateTextStyle.fromMap({
          WidgetState.selected: TextStyle(
            fontSize: 13,
            color: scheme.primary,
          ),
          WidgetState.any: TextStyle(
            fontSize: 13,
            color: scheme.onSurfaceVariant,
          ),
        }),
      ),
      bottomAppBarTheme: BottomAppBarThemeData(
        color: scheme.surface,
      ),
      navigationRailTheme: NavigationRailThemeData(
        backgroundColor: scheme.surfaceBright,
        elevation: 0,
        useIndicator: false,
        groupAlignment: -0.8,
        labelType: NavigationRailLabelType.selected,
        selectedIconTheme: IconThemeData(size: 30, color: scheme.primary),
        unselectedIconTheme: IconThemeData(size: 30, color: scheme.outline),
        selectedLabelTextStyle: TextStyle(color: scheme.primary),
      ),
      expansionTileTheme: ExpansionTileThemeData(
        backgroundColor: scheme.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        collapsedBackgroundColor: scheme.secondary.withValues(alpha: 0.2),
        collapsedShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: isLight ? scheme.surface : scheme.surfaceContainerHigh,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(40),
          ),
        ),
      ),
      cardTheme: CardThemeData(
        color: scheme.surfaceBright,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
          side: BorderSide(color: scheme.outline),
        ),
      ),
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty<Color>.fromMap({
          WidgetState.selected: scheme.primary,
          WidgetState.any: scheme.surfaceContainerLow,
        }),
        side: BorderSide(color: scheme.outline),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(4),
        ),
      ),
      chipTheme: ChipThemeData(
        pressElevation: 0.1,
        showCheckmark: false,
        backgroundColor: scheme.surfaceBright,
        selectedColor: scheme.surfaceBright,
        labelStyle: TextStyle(color: scheme.onSurface),
        secondaryLabelStyle: TextStyle(color: scheme.onSurface),
        brightness: scheme.brightness,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        secondarySelectedColor: scheme.primaryContainer,
        elevation: 0.1,
      ),
      listTileTheme: ListTileThemeData(
        tileColor: scheme.surfaceBright,
        selectedColor: scheme.onPrimary,
        selectedTileColor: scheme.primary,
        iconColor: scheme.onSurfaceVariant,
        textColor: scheme.onSurface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: isLight
            ? scheme.surface
            : scheme.surfaceContainerHighest,
        barrierColor: Colors.black26,
      ),
      dividerTheme: DividerThemeData(
        color: isLight
            ? scheme.outlineVariant
            : scheme.outline.withValues(alpha: 0.6),
      ),
      datePickerTheme: DatePickerThemeData(
        backgroundColor: isLight
            ? scheme.surfaceBright
            : scheme.surfaceContainerHighest,
      ),
      timePickerTheme: TimePickerThemeData(
        backgroundColor: isLight
            ? scheme.surfaceBright
            : scheme.surfaceContainerHighest,
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty<Color>.fromMap({
          WidgetState.selected: scheme.primary,
          WidgetState.any: scheme.onSurfaceVariant,
        }),
        trackColor: WidgetStateProperty<Color>.fromMap({
          WidgetState.selected: scheme.primary.withValues(alpha: 0.5),
          WidgetState.any: scheme.onSurfaceVariant.withValues(alpha: 0.3),
        }),
        trackOutlineColor: WidgetStateProperty<Color>.fromMap({
          WidgetState.selected: scheme.primary.withValues(alpha: 0.5),
          WidgetState.any: scheme.onSurfaceVariant.withValues(alpha: 0.5),
        }),
      ),
      extensions: {
        BrandColors.make(scheme),
      },
    );
  }
}
