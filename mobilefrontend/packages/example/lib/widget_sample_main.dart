import 'package:example/widget_sample/constants.dart';
import 'package:example/widget_sample/home.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const DevApp());
}

class DevApp extends StatefulWidget {
  const DevApp({super.key});

  @override
  State<DevApp> createState() => _DevAppState();
}

class _DevAppState extends State<DevApp> {
  bool isMaterial3 = true;
  ThemeMode themeMode = ThemeMode.system;
  ColorSeed colorSelected = ColorSeed.baseColor;
  ColorImageProvider imageSelected = ColorImageProvider.leaves;
  ColorScheme imageColorScheme = const ColorScheme.light();
  ColorSelectionMethod colorSelectionMethod = ColorSelectionMethod.colorSeed;

  bool get isLightMode => switch (themeMode) {
    ThemeMode.system =>
      View.of(context).platformDispatcher.platformBrightness ==
          Brightness.light,
    ThemeMode.light => true,
    ThemeMode.dark => false,
  };

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Widgets Sample',
      themeMode: themeMode,
      theme: ThemeData(
        colorSchemeSeed: colorSelectionMethod == ColorSelectionMethod.colorSeed
            ? colorSelected.color
            : null,
        colorScheme: colorSelectionMethod == ColorSelectionMethod.image
            ? imageColorScheme
            : null,
        useMaterial3: isMaterial3,
        brightness: Brightness.light,
      ),
      darkTheme: ThemeData(
        colorSchemeSeed: colorSelectionMethod == ColorSelectionMethod.colorSeed
            ? colorSelected.color
            : imageColorScheme.primary,
        useMaterial3: isMaterial3,
        brightness: Brightness.dark,
      ),
      home: Home(
        isLightMode: isLightMode,
        isMaterial3: isMaterial3,
        colorSelected: colorSelected,
        imageSelected: imageSelected,
        colorSelectionMethod: colorSelectionMethod,
        toggleThemeMode: () {
          setState(() {
            themeMode = isLightMode ? ThemeMode.dark : ThemeMode.light;
          });
        },
        changeMaterialVersion: () {
          setState(() {
            isMaterial3 = !isMaterial3;
          });
        },
        handleColorSelect: (value) {
          setState(() {
            colorSelectionMethod = ColorSelectionMethod.colorSeed;
            colorSelected = ColorSeed.values[value];
          });
        },
        handleImageSelect: (value) {
          ColorScheme.fromImageProvider(
            provider: NetworkImage(ColorImageProvider.values[value].url),
          ).then((newScheme) {
            setState(() {
              colorSelectionMethod = ColorSelectionMethod.image;
              imageSelected = ColorImageProvider.values[value];
              imageColorScheme = newScheme;
            });
          });
        },
      ),
    );
  }
}
