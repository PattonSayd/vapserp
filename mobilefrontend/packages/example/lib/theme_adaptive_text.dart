// import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';

// import 'package:ui_library/ui_library.dart';

// // Конфигурация шрифтов для разных платформ
// class PlatformFonts {
//   static const Map<TargetPlatform, String> defaultFonts = {
//     TargetPlatform.android: 'Roboto',
//     TargetPlatform.iOS: 'SF Pro Text',
//     TargetPlatform.macOS: 'SF Pro Text',
//     TargetPlatform.windows: 'Segoe UI',
//     TargetPlatform.linux: 'Ubuntu',
//     TargetPlatform.fuchsia: 'Roboto',
//   };

//   // Системные шрифты по платформам
//   static const Map<TargetPlatform, List<String>> systemFonts = {
//     TargetPlatform.android: [
//       'Roboto',
//       'Noto Sans',
//       'Source Sans Pro',
//     ],
//     TargetPlatform.iOS: [
//       'SF Pro Text',
//       'SF Pro Display',
//       'Helvetica Neue',
//       'Arial',
//     ],
//     TargetPlatform.macOS: [
//       'SF Pro Text',
//       'SF Pro Display',
//       'Helvetica Neue',
//       'Arial',
//     ],
//     TargetPlatform.windows: [
//       'Segoe UI',
//       'Calibri',
//       'Arial',
//       'Tahoma',
//     ],
//     TargetPlatform.linux: [
//       'Ubuntu',
//       'Liberation Sans',
//       'DejaVu Sans',
//       'Arial',
//     ],
//   };

//   // Получить шрифт по умолчанию для текущей платформы
//   static String getDefaultFontForPlatform() {
//     return defaultFonts[defaultTargetPlatform] ?? 'Roboto';
//   }

//   // Получить список доступных шрифтов для платформы
//   static List<String> getSystemFontsForPlatform() {
//     return systemFonts[defaultTargetPlatform] ?? ['Roboto'];
//   }

//   // Проверить доступность шрифта на платформе
//   static bool isFontAvailableOnPlatform(String fontFamily) {
//     final platformFonts = systemFonts[defaultTargetPlatform] ?? [];
//     return platformFonts.contains(fontFamily);
//   }
// }

// // Расширенные настройки темы с платформо-зависимыми шрифтами
// class AdaptiveThemeSettings {
//   final bool useMaterial3;
//   final UsedTheme usedTheme; // замените на ваш тип
//   final Map<TargetPlatform, String?> platformFonts;
//   final String? customFontFamily;
//   final double fontScale;
//   final bool useSystemFonts;
//   final bool adaptiveTypography;

//   const AdaptiveThemeSettings({
//     this.useMaterial3 = true,
//     required this.usedTheme,
//     this.platformFonts = const {},
//     this.customFontFamily,
//     this.fontScale = 1.0,
//     this.useSystemFonts = true,
//     this.adaptiveTypography = true,
//   });

//   // Получить шрифт для текущей платформы
//   String? getFontForCurrentPlatform() {
//     if (!useSystemFonts && customFontFamily != null) {
//       return customFontFamily;
//     }

//     // Сначала проверяем кастомные шрифты для платформы
//     final platformFont = platformFonts[defaultTargetPlatform];
//     if (platformFont != null) {
//       return platformFont;
//     }

//     // Затем используем системный шрифт по умолчанию
//     if (useSystemFonts) {
//       return PlatformFonts.getDefaultFontForPlatform();
//     }

//     return customFontFamily;
//   }

//   AdaptiveThemeSettings copyWith({
//     bool? useMaterial3,
//     UsedTheme? usedTheme,
//     Map<TargetPlatform, String?>? platformFonts,
//     String? customFontFamily,
//     double? fontScale,
//     bool? useSystemFonts,
//     bool? adaptiveTypography,
//   }) {
//     return AdaptiveThemeSettings(
//       useMaterial3: useMaterial3 ?? this.useMaterial3,
//       usedTheme: usedTheme ?? this.usedTheme,
//       platformFonts: platformFonts ?? this.platformFonts,
//       customFontFamily: customFontFamily ?? this.customFontFamily,
//       fontScale: fontScale ?? this.fontScale,
//       useSystemFonts: useSystemFonts ?? this.useSystemFonts,
//       adaptiveTypography: adaptiveTypography ?? this.adaptiveTypography,
//     );
//   }

//   AdaptiveThemeSettings copyWithPlatformFont(
//     TargetPlatform platform,
//     String? fontFamily,
//   ) {
//     final newPlatformFonts = Map<TargetPlatform, String?>.from(platformFonts);
//     newPlatformFonts[platform] = fontFamily;
//     return copyWith(platformFonts: newPlatformFonts);
//   }
// }

// // Обновленный класс Themes с адаптивной поддержкой
// abstract class AdaptiveThemes {
//   const AdaptiveThemes._();

//   static ThemeData use(Brightness brightness, AdaptiveThemeSettings settings) {
//     final scheme = settings.usedTheme.byBrightness(brightness);
//     return from(scheme, settings);
//   }

//   static ThemeData from(ColorScheme scheme, AdaptiveThemeSettings settings) {
//     final bool isLight = scheme.brightness == Brightness.light;
//     const VisualDensity visualDensity = VisualDensity.standard;

//     // Получаем шрифт для текущей платформы
//     final String? platformFont = settings.getFontForCurrentPlatform();

//     // Создаем адаптивный TextTheme
//     final TextTheme textTheme = _createAdaptiveTextTheme(
//       scheme,
//       fontFamily: platformFont,
//       fontScale: settings.fontScale,
//       adaptiveTypography: settings.adaptiveTypography,
//     );

//     return ThemeData(
//       useMaterial3: settings.useMaterial3,
//       colorScheme: scheme,
//       visualDensity: visualDensity,

//       textTheme: textTheme,
//       primaryTextTheme: textTheme,

//       typography: Typography.material2021(
//         platform: defaultTargetPlatform,
//         colorScheme: scheme,
//       ),

//       // Остальная конфигурация темы...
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
//         titleTextStyle: textTheme.titleLarge?.copyWith(
//           color: scheme.onSurface,
//           fontWeight: _getPlatformFontWeight(),
//         ),
//       ),

//       elevatedButtonTheme: ElevatedButtonThemeData(
//         style: ElevatedButton.styleFrom(
//           foregroundColor: scheme.onPrimary,
//           backgroundColor: scheme.primary,
//           textStyle: textTheme.labelLarge,
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(_getPlatformBorderRadius()),
//           ),
//         ),
//       ),

//       filledButtonTheme: FilledButtonThemeData(
//         style: FilledButton.styleFrom(
//           minimumSize: const Size(double.infinity, 48),
//           textStyle: textTheme.labelLarge,
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(_getPlatformBorderRadius()),
//           ),
//         ),
//       ),
//     );
//   }

//   // Создание адаптивного TextTheme
//   static TextTheme _createAdaptiveTextTheme(
//     ColorScheme scheme, {
//     String? fontFamily,
//     double fontScale = 1.0,
//     bool adaptiveTypography = true,
//   }) {
//     // Получаем базовую типографику для платформы
//     final Typography typography = Typography.material2021(
//       platform: defaultTargetPlatform,
//       colorScheme: scheme,
//     );

//     final TextTheme baseTextTheme = scheme.brightness == Brightness.light
//         ? typography.black
//         : typography.white;

//     // Применяем платформо-специфичные настройки
//     TextTheme adaptedTheme = baseTextTheme;

//     if (adaptiveTypography) {
//       adaptedTheme = _applyPlatformSpecificTypography(baseTextTheme);
//     }

//     // Применяем кастомное семейство шрифтов и масштаб
//     return adaptedTheme.apply(
//       fontFamily: fontFamily,
//       fontSizeFactor: fontScale,
//       bodyColor: scheme.onSurface,
//       displayColor: scheme.onSurface,
//     );
//   }

//   // Применение платформо-специфичной типографики
//   static TextTheme _applyPlatformSpecificTypography(TextTheme baseTheme) {
//     switch (defaultTargetPlatform) {
//       case TargetPlatform.iOS:
//       case TargetPlatform.macOS:
//         // iOS/macOS предпочитает более легкие веса шрифтов
//         return baseTheme.copyWith(
//           displayLarge: baseTheme.displayLarge?.copyWith(
//             fontWeight: FontWeight.w300,
//           ),
//           displayMedium: baseTheme.displayMedium?.copyWith(
//             fontWeight: FontWeight.w300,
//           ),
//           displaySmall: baseTheme.displaySmall?.copyWith(
//             fontWeight: FontWeight.w400,
//           ),
//           headlineLarge: baseTheme.headlineLarge?.copyWith(
//             fontWeight: FontWeight.w400,
//           ),
//           headlineMedium: baseTheme.headlineMedium?.copyWith(
//             fontWeight: FontWeight.w400,
//           ),
//           headlineSmall: baseTheme.headlineSmall?.copyWith(
//             fontWeight: FontWeight.w500,
//           ),
//           titleLarge: baseTheme.titleLarge?.copyWith(
//             fontWeight: FontWeight.w500,
//           ),
//           titleMedium: baseTheme.titleMedium?.copyWith(
//             fontWeight: FontWeight.w500,
//           ),
//           titleSmall: baseTheme.titleSmall?.copyWith(
//             fontWeight: FontWeight.w600,
//           ),
//         );

//       case TargetPlatform.android:
//       case TargetPlatform.fuchsia:
//         // Android предпочитает стандартные веса
//         return baseTheme.copyWith(
//           displayLarge: baseTheme.displayLarge?.copyWith(
//             fontWeight: FontWeight.w400,
//           ),
//           displayMedium: baseTheme.displayMedium?.copyWith(
//             fontWeight: FontWeight.w400,
//           ),
//           displaySmall: baseTheme.displaySmall?.copyWith(
//             fontWeight: FontWeight.w400,
//           ),
//           headlineLarge: baseTheme.headlineLarge?.copyWith(
//             fontWeight: FontWeight.w600,
//           ),
//           headlineMedium: baseTheme.headlineMedium?.copyWith(
//             fontWeight: FontWeight.w600,
//           ),
//           headlineSmall: baseTheme.headlineSmall?.copyWith(
//             fontWeight: FontWeight.w600,
//           ),
//           titleLarge: baseTheme.titleLarge?.copyWith(
//             fontWeight: FontWeight.w600,
//           ),
//           titleMedium: baseTheme.titleMedium?.copyWith(
//             fontWeight: FontWeight.w500,
//           ),
//           titleSmall: baseTheme.titleSmall?.copyWith(
//             fontWeight: FontWeight.w500,
//           ),
//         );

//       case TargetPlatform.windows:
//       case TargetPlatform.linux:
//         // Desktop платформы
//         return baseTheme.copyWith(
//           displayLarge: baseTheme.displayLarge?.copyWith(
//             fontWeight: FontWeight.w300,
//           ),
//           displayMedium: baseTheme.displayMedium?.copyWith(
//             fontWeight: FontWeight.w400,
//           ),
//           displaySmall: baseTheme.displaySmall?.copyWith(
//             fontWeight: FontWeight.w400,
//           ),
//           headlineLarge: baseTheme.headlineLarge?.copyWith(
//             fontWeight: FontWeight.w500,
//           ),
//           headlineMedium: baseTheme.headlineMedium?.copyWith(
//             fontWeight: FontWeight.w500,
//           ),
//           headlineSmall: baseTheme.headlineSmall?.copyWith(
//             fontWeight: FontWeight.w600,
//           ),
//           titleLarge: baseTheme.titleLarge?.copyWith(
//             fontWeight: FontWeight.w600,
//           ),
//           titleMedium: baseTheme.titleMedium?.copyWith(
//             fontWeight: FontWeight.w500,
//           ),
//           titleSmall: baseTheme.titleSmall?.copyWith(
//             fontWeight: FontWeight.w500,
//           ),
//         );

//       default:
//         return baseTheme;
//     }
//   }

//   // Получение платформо-специфичного веса шрифта
//   static FontWeight _getPlatformFontWeight() {
//     switch (defaultTargetPlatform) {
//       case TargetPlatform.iOS:
//       case TargetPlatform.macOS:
//         return FontWeight.w500;
//       case TargetPlatform.android:
//       case TargetPlatform.fuchsia:
//         return FontWeight.w600;
//       case TargetPlatform.windows:
//       case TargetPlatform.linux:
//         return FontWeight.w600;
//       default:
//         return FontWeight.w600;
//     }
//   }

//   // Получение платформо-специфичного радиуса границ
//   static double _getPlatformBorderRadius() {
//     switch (defaultTargetPlatform) {
//       case TargetPlatform.iOS:
//       case TargetPlatform.macOS:
//         return 8.0;
//       case TargetPlatform.android:
//       case TargetPlatform.fuchsia:
//         return 4.0;
//       case TargetPlatform.windows:
//       case TargetPlatform.linux:
//         return 4.0;
//       default:
//         return 8.0;
//     }
//   }
// }

// // Виджет для настройки шрифтов по платформам
// class PlatformFontSelector extends StatelessWidget {
//   final AdaptiveThemeSettings settings;
//   final ValueChanged<AdaptiveThemeSettings> onSettingsChanged;

//   const PlatformFontSelector({
//     Key? key,
//     required this.settings,
//     required this.onSettingsChanged,
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         // Переключатель использования системных шрифтов
//         SwitchListTile(
//           title: const Text('Use System Fonts'),
//           subtitle: const Text('Automatically adapt fonts for each platform'),
//           value: settings.useSystemFonts,
//           onChanged: (value) {
//             onSettingsChanged(settings.copyWith(useSystemFonts: value));
//           },
//         ),

//         if (!settings.useSystemFonts) ...[
//           const SizedBox(height: 16),
//           Text(
//             'Custom Font Family',
//             style: Theme.of(context).textTheme.titleMedium,
//           ),
//           const SizedBox(height: 8),
//           _buildFontFamilyDropdown(context),
//         ],

//         if (settings.useSystemFonts) ...[
//           const SizedBox(height: 16),
//           Text(
//             'Platform-Specific Fonts',
//             style: Theme.of(context).textTheme.titleMedium,
//           ),
//           const SizedBox(height: 8),
//           ..._buildPlatformFontSelectors(context),
//         ],

//         const SizedBox(height: 16),
//         // Настройка масштаба шрифта
//         Text(
//           'Font Scale: ${(settings.fontScale * 100).toInt()}%',
//           style: Theme.of(context).textTheme.titleMedium,
//         ),
//         Slider(
//           value: settings.fontScale,
//           min: 0.8,
//           max: 1.5,
//           divisions: 14,
//           label: '${(settings.fontScale * 100).toInt()}%',
//           onChanged: (value) {
//             onSettingsChanged(settings.copyWith(fontScale: value));
//           },
//         ),

//         const SizedBox(height: 16),
//         // Превью
//         _buildFontPreview(context),
//       ],
//     );
//   }

//   Widget _buildFontFamilyDropdown(BuildContext context) {
//     final availableFonts = [
//       'Roboto',
//       'Open Sans',
//       'Lato',
//       'Montserrat',
//       'Nunito',
//       'Poppins',
//       'Inter',
//     ];

//     return DropdownButtonFormField<String>(
//       value: settings.customFontFamily,
//       decoration: const InputDecoration(
//         border: OutlineInputBorder(),
//         hintText: 'Select font family',
//       ),
//       items: availableFonts.map((font) {
//         return DropdownMenuItem(
//           value: font,
//           child: Text(font, style: TextStyle(fontFamily: font)),
//         );
//       }).toList(),
//       onChanged: (value) {
//         onSettingsChanged(settings.copyWith(customFontFamily: value));
//       },
//     );
//   }

//   List<Widget> _buildPlatformFontSelectors(BuildContext context) {
//     final platforms = [
//       TargetPlatform.android,
//       TargetPlatform.iOS,
//       TargetPlatform.windows,
//       TargetPlatform.macOS,
//       TargetPlatform.linux,
//     ];

//     return platforms.map((platform) {
//       final platformName = platform.toString().split('.').last;
//       final systemFonts = PlatformFonts.systemFonts[platform] ?? [];
//       final currentFont = settings.platformFonts[platform];

//       return Card(
//         margin: const EdgeInsets.only(bottom: 8),
//         child: Padding(
//           padding: const EdgeInsets.all(12),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 platformName.toUpperCase(),
//                 style: Theme.of(context).textTheme.labelLarge,
//               ),
//               const SizedBox(height: 8),
//               DropdownButtonFormField<String>(
//                 value: currentFont,
//                 decoration: InputDecoration(
//                   border: const OutlineInputBorder(),
//                   hintText: 'Default (${PlatformFonts.defaultFonts[platform]})',
//                   isDense: true,
//                 ),
//                 items: [
//                   const DropdownMenuItem<String>(
//                     value: null,
//                     child: Text('Use Default'),
//                   ),
//                   ...systemFonts.map((font) {
//                     return DropdownMenuItem(
//                       value: font,
//                       child: Text(font, style: TextStyle(fontFamily: font)),
//                     );
//                   }).toList(),
//                 ],
//                 onChanged: (value) {
//                   onSettingsChanged(
//                     settings.copyWithPlatformFont(platform, value),
//                   );
//                 },
//               ),
//             ],
//           ),
//         ),
//       );
//     }).toList();
//   }

//   Widget _buildFontPreview(BuildContext context) {
//     final currentFont = settings.getFontForCurrentPlatform();
//     final currentPlatform = defaultTargetPlatform.toString().split('.').last;

//     return Card(
//       child: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               'Preview ($currentPlatform)',
//               style: Theme.of(context).textTheme.titleMedium,
//             ),
//             const SizedBox(height: 8),
//             if (currentFont != null)
//               Text(
//                 'Font: $currentFont',
//                 style: Theme.of(context).textTheme.bodySmall?.copyWith(
//                   color: Theme.of(context).colorScheme.onSurfaceVariant,
//                 ),
//               ),
//             const SizedBox(height: 8),
//             Text(
//               'The quick brown fox jumps over the lazy dog',
//               style: TextStyle(
//                 fontFamily: currentFont,
//                 fontSize: 16 * settings.fontScale,
//               ),
//             ),
//             Text(
//               'ABCDEFGHIJKLMNOPQRSTUVWXYZ',
//               style: TextStyle(
//                 fontFamily: currentFont,
//                 fontSize: 14 * settings.fontScale,
//                 fontWeight: FontWeight.w500,
//               ),
//             ),
//             Text(
//               '0123456789',
//               style: TextStyle(
//                 fontFamily: currentFont,
//                 fontSize: 14 * settings.fontScale,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
