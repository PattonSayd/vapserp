// import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';
// import 'package:ui_library/ui_library.dart';

// class ThemeSettings {
//   final bool useMaterial3;
//   final UsedTheme usedTheme; // замените на ваш тип
//   final String? fontFamily;
//   final double fontScale;

//   const ThemeSettings({
//     this.useMaterial3 = true,
//     required this.usedTheme,
//     this.fontFamily,
//     this.fontScale = 1.0,
//   });

//   ThemeSettings copyWith({
//     bool? useMaterial3,
//     UsedTheme? usedTheme,
//     String? fontFamily,
//     double? fontScale,
//   }) {
//     return ThemeSettings(
//       useMaterial3: useMaterial3 ?? this.useMaterial3,
//       usedTheme: usedTheme ?? this.usedTheme,
//       fontFamily: fontFamily ?? this.fontFamily,
//       fontScale: fontScale ?? this.fontScale,
//     );
//   }

//   ThemeSettings copyWithFontFamily(String? fontFamily) {
//     return copyWith(fontFamily: fontFamily);
//   }
// }

// abstract class Themes {
//   const Themes._();

//   static ThemeData use(Brightness brightness, ThemeSettings settings) {
//     final scheme = settings.usedTheme.byBrightness(brightness);
//     return from(scheme, settings);
//   }

//   static ThemeData from(ColorScheme scheme, ThemeSettings settings) {
//     final bool isLight = scheme.brightness == Brightness.light;

//     const VisualDensity visualDensity = VisualDensity.standard;

//     // Создаем кастомный TextTheme
//     final TextTheme textTheme = _createTextTheme(
//       scheme,
//       fontFamily: settings.fontFamily, // добавьте это поле в ThemeSettings
//     );

//     return ThemeData(
//       useMaterial3: settings.useMaterial3,
//       colorScheme: scheme,
//       visualDensity: visualDensity,

//       // Используем кастомный TextTheme
//       textTheme: textTheme,
//       primaryTextTheme: textTheme,

//       typography: Typography.material2021(
//         platform: defaultTargetPlatform,
//         colorScheme: scheme,
//       ),

//       splashFactory: NoSplash.splashFactory,
//       dividerColor: scheme.outlineVariant,
//       primaryColor: scheme.primary,
//       primaryColorDark: isLight ? scheme.secondary : scheme.onPrimary,
//       primaryColorLight: isLight ? scheme.secondaryContainer : scheme.secondary,
//       secondaryHeaderColor: isLight
//           ? scheme.primaryContainer
//           : scheme.secondaryContainer,

//       appBarTheme: AppBarTheme(
//         elevation: 0,
//         scrolledUnderElevation: 0.2,
//         shadowColor: isLight ? scheme.shadow : scheme.onSurface,
//         backgroundColor: scheme.surface,
//         shape: const RoundedRectangleBorder(),
//         surfaceTintColor: scheme.surface,
//         // Применяем кастомный шрифт к заголовку AppBar
//         titleTextStyle: textTheme.titleLarge?.copyWith(
//           color: scheme.onSurface,
//           fontWeight: FontWeight.w600,
//         ),
//       ),

//       iconButtonTheme: IconButtonThemeData(
//         style: IconButton.styleFrom(
//           highlightColor: Colors.transparent,
//         ),
//       ),

//       elevatedButtonTheme: ElevatedButtonThemeData(
//         style: ElevatedButton.styleFrom(
//           foregroundColor: scheme.onPrimary,
//           backgroundColor: scheme.primary,
//           textStyle: textTheme.labelLarge, // Применяем кастомный шрифт
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(8),
//           ),
//         ),
//       ),

//       filledButtonTheme: FilledButtonThemeData(
//         style: FilledButton.styleFrom(
//           minimumSize: const Size(double.infinity, 48),
//           textStyle: textTheme.labelLarge, // Применяем кастомный шрифт
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(8),
//           ),
//         ),
//       ),

//       navigationBarTheme: NavigationBarThemeData(
//         overlayColor: const WidgetStatePropertyAll(Colors.transparent),
//         elevation: 10,
//         height: 60,
//         shadowColor: scheme.shadow,
//         indicatorColor: Colors.transparent,
//         backgroundColor: scheme.surface,
//         labelBehavior: NavigationDestinationLabelBehavior.onlyShowSelected,
//         labelTextStyle: WidgetStateTextStyle.resolveWith((state) {
//           final baseStyle = textTheme.labelMedium ?? const TextStyle();
//           if (state.contains(WidgetState.selected)) {
//             return baseStyle.copyWith(
//               fontSize: 13,
//               color: scheme.primary,
//             );
//           } else {
//             return baseStyle.copyWith(
//               fontSize: 13,
//               color: scheme.outline,
//             );
//           }
//         }),
//       ),

//       navigationRailTheme: NavigationRailThemeData(
//         elevation: 0,
//         useIndicator: false,
//         groupAlignment: -0.8,
//         labelType: NavigationRailLabelType.selected,
//         selectedIconTheme: IconThemeData(size: 30, color: scheme.primary),
//         unselectedIconTheme: IconThemeData(size: 30, color: scheme.outline),
//         selectedLabelTextStyle: textTheme.labelMedium?.copyWith(
//           color: scheme.primary,
//         ),
//         unselectedLabelTextStyle: textTheme.labelMedium?.copyWith(
//           color: scheme.outline,
//         ),
//       ),
//     );
//   }

//   // Метод для создания кастомного TextTheme
//   static TextTheme _createTextTheme(ColorScheme scheme, {String? fontFamily}) {
//     // Базовая типографика Material 3
//     final TextTheme baseTextTheme = Typography.material2021(
//       platform: defaultTargetPlatform,
//       colorScheme: scheme,
//     ).black; // или .white в зависимости от яркости

//     // Применяем кастомное семейство шрифтов ко всем стилям
//     return baseTextTheme
//         .apply(
//           fontFamily: fontFamily,
//           bodyColor: scheme.onSurface,
//           displayColor: scheme.onSurface,
//         )
//         .copyWith(
//           // Дополнительная настройка конкретных стилей
//           displayLarge: baseTextTheme.displayLarge?.copyWith(
//             fontFamily: fontFamily,
//             color: scheme.onSurface,
//             fontWeight: FontWeight.w400,
//           ),
//           displayMedium: baseTextTheme.displayMedium?.copyWith(
//             fontFamily: fontFamily,
//             color: scheme.onSurface,
//             fontWeight: FontWeight.w400,
//           ),
//           displaySmall: baseTextTheme.displaySmall?.copyWith(
//             fontFamily: fontFamily,
//             color: scheme.onSurface,
//             fontWeight: FontWeight.w400,
//           ),
//           headlineLarge: baseTextTheme.headlineLarge?.copyWith(
//             fontFamily: fontFamily,
//             color: scheme.onSurface,
//             fontWeight: FontWeight.w600,
//           ),
//           headlineMedium: baseTextTheme.headlineMedium?.copyWith(
//             fontFamily: fontFamily,
//             color: scheme.onSurface,
//             fontWeight: FontWeight.w600,
//           ),
//           headlineSmall: baseTextTheme.headlineSmall?.copyWith(
//             fontFamily: fontFamily,
//             color: scheme.onSurface,
//             fontWeight: FontWeight.w600,
//           ),
//           titleLarge: baseTextTheme.titleLarge?.copyWith(
//             fontFamily: fontFamily,
//             color: scheme.onSurface,
//             fontWeight: FontWeight.w600,
//           ),
//           titleMedium: baseTextTheme.titleMedium?.copyWith(
//             fontFamily: fontFamily,
//             color: scheme.onSurface,
//             fontWeight: FontWeight.w500,
//           ),
//           titleSmall: baseTextTheme.titleSmall?.copyWith(
//             fontFamily: fontFamily,
//             color: scheme.onSurface,
//             fontWeight: FontWeight.w500,
//           ),
//           bodyLarge: baseTextTheme.bodyLarge?.copyWith(
//             fontFamily: fontFamily,
//             color: scheme.onSurface,
//           ),
//           bodyMedium: baseTextTheme.bodyMedium?.copyWith(
//             fontFamily: fontFamily,
//             color: scheme.onSurface,
//           ),
//           bodySmall: baseTextTheme.bodySmall?.copyWith(
//             fontFamily: fontFamily,
//             color: scheme.onSurface,
//           ),
//           labelLarge: baseTextTheme.labelLarge?.copyWith(
//             fontFamily: fontFamily,
//             color: scheme.onSurface,
//             fontWeight: FontWeight.w500,
//           ),
//           labelMedium: baseTextTheme.labelMedium?.copyWith(
//             fontFamily: fontFamily,
//             color: scheme.onSurface,
//             fontWeight: FontWeight.w500,
//           ),
//           labelSmall: baseTextTheme.labelSmall?.copyWith(
//             fontFamily: fontFamily,
//             color: scheme.onSurface,
//             fontWeight: FontWeight.w500,
//           ),
//         );
//   }

//   // Вспомогательный метод для создания TextTheme с конкретным шрифтом
//   static TextTheme createCustomTextTheme({
//     required ColorScheme colorScheme,
//     String? fontFamily,
//     double? fontSizeScale = 1.0,
//   }) {
//     return _createTextTheme(colorScheme, fontFamily: fontFamily).apply(
//       fontSizeFactor: fontSizeScale ?? 1.0,
//     );
//   }
// }

// // Расширение для ThemeSettings (добавьте это в ваш файл ThemeSettings)
// extension ThemeSettingsExtension on ThemeSettings {
//   // Добавьте это поле в ваш класс ThemeSettings
//   String? get fontFamily => 'Roboto'; // или любой другой шрифт по умолчанию

//   // Метод для создания копии с новым шрифтом
//   ThemeSettings copyWithFontFamily(String? fontFamily) {
//     // Реализуйте этот метод в соответствии с вашей структурой ThemeSettings
//     return this; // заглушка
//   }
// }

// // Пример использования разных шрифтов
// class FontFamilies {
//   static const String roboto = 'Roboto';
//   static const String openSans = 'Open Sans';
//   static const String lato = 'Lato';
//   static const String montserrat = 'Montserrat';
//   static const String nunito = 'Nunito';
//   static const String poppins = 'Poppins';
//   static const String inter = 'Inter';
//   static const String sourceCodePro = 'Source Code Pro';
// }
