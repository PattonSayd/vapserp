import 'package:example/widget_sample/constants.dart';
import 'package:example/widget_sample/widgets/color_palletes/color_scheme_widget.dart';
import 'package:flutter/material.dart';

class ColorPalettesScreen extends StatelessWidget {
  const ColorPalettesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Color selectedColor = Theme.of(context).primaryColor;
    ThemeData lightTheme = ThemeData(
      colorSchemeSeed: selectedColor,
      brightness: Brightness.light,
    );
    ThemeData darkTheme = ThemeData(
      colorSchemeSeed: selectedColor,
      brightness: Brightness.dark,
    );

    Widget schemeLabel(String brightness) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 15),
      child: Text(
        brightness,
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
    );

    Widget schemeView(ThemeData theme) => Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: ColorSchemeWidget(colorScheme: theme.colorScheme),
    );

    return Expanded(
      child: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          if (constraints.maxWidth < narrowScreenWidthThreshold) {
            return SingleChildScrollView(
              child: Column(
                children: [
                  colDivider,
                  schemeLabel('Light ColorScheme'),
                  schemeView(lightTheme),
                  colDivider,
                  colDivider,
                  schemeLabel('Dark ColorScheme'),
                  schemeView(darkTheme),
                ],
              ),
            );
          } else {
            return SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.only(top: 5),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            children: [
                              schemeLabel('Light ColorScheme'),
                              schemeView(lightTheme),
                            ],
                          ),
                        ),
                        Expanded(
                          child: Column(
                            children: [
                              schemeLabel('Dark ColorScheme'),
                              schemeView(darkTheme),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          }
        },
      ),
    );
  }
}
