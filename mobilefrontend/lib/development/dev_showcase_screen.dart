// ignore_for_file: unused_element_parameter

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:ui_library/ui_library.dart';
import 'package:vaps_erp/core/localization/app_locale.dart';
import 'package:vaps_erp/core/theme/domain/used_theme.dart';
import 'package:vaps_erp/features/settings/data/settings.dart';
import 'package:vaps_erp/features/appearance/presentation/providers/theme_settings_provider.dart';
import 'package:vaps_erp/generated/l10n.dart';

class DevShowcaseScreen extends ConsumerWidget {
  const DevShowcaseScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeSettings = ref.watch(themeSettingsProvider);
    return Scaffold(
      appBar: AppBar(
        // backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text("Theme Showcase"),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(4.0),
          children: <Widget>[
            const _ThemeModeListTile(),
            const Text('Used theme', style: TextStyle(fontSize: 20)),
            Wrap(
              spacing: 8.0,
              children: UsedTheme.values.map((UsedTheme theme) {
                return ChoiceChip(
                  label: Row(
                    children: <Widget>[
                      Icon(theme.icon),
                      const SizedBox(width: 8),
                      Text(theme.label),
                    ],
                  ),
                  selected: themeSettings.usedTheme == theme,
                  onSelected: (bool selected) {
                    if (selected) {
                      ref
                          .read(Settings.usedThemeProvider.notifier)
                          .set(theme.index);
                      // setState(() {});
                    }
                  },
                );
              }).toList(),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                const Text('Use Material 3'),
                Switch(
                  value: themeSettings.useMaterial3,
                  onChanged: (bool value) {
                    ref.read(Settings.useMaterial3Provider.notifier).set(value);
                  },
                ),
              ],
            ),
            Text(S.of(context).appTitle),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: () {
                    ref
                        .read(Settings.localeProvider.notifier)
                        .set(
                          AppLocale.en.code,
                        );
                  },
                  icon: Text(AppLocale.en.flag),
                ),
                IconButton(
                  onPressed: () {
                    ref
                        .read(Settings.localeProvider.notifier)
                        .set(
                          AppLocale.ru.code,
                        );
                  },
                  icon: Text(AppLocale.ru.flag),
                ),
                IconButton(
                  onPressed: () {
                    ref
                        .read(Settings.localeProvider.notifier)
                        .set(
                          AppLocale.az.code,
                        );
                  },
                  icon: Text(AppLocale.az.flag),
                ),
                IconButton(
                  onPressed: () {
                    ref
                        .read(Settings.localeProvider.notifier)
                        .set(
                          AppLocale.tr.code,
                        );
                  },
                  icon: Text(AppLocale.tr.flag),
                ),
              ],
            ),
            const _TextScaleShowcase(),
            const ShowColorSchemeColors(),
            const ShowThemeDataColors(),
            const ShowSubThemeColors(),
            const SizedBox(height: 20),
            TextThemeColumnShowcase(textTheme: Theme.of(context).textTheme),
            const SizedBox(height: 20),
            TextThemeColumnShowcase(
              textTheme: Theme.of(context).primaryTextTheme,
            ),
            const ColorPaletteColumns(),
          ],
        ),
      ),
      // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}

class _ThemeModeListTile extends ConsumerWidget {
  const _ThemeModeListTile();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mode = ref.watch(Settings.themeModeProvider);
    final themeMode = ThemeMode.values[mode];
    return ListTile(
      title: const Text('Theme mode'),
      subtitle: Text(themeMode.name),
      trailing: _ThemeModeToggleButtons(themeMode: themeMode),
    );
  }
}

class _ThemeModeToggleButtons extends ConsumerWidget {
  const _ThemeModeToggleButtons({super.key, required this.themeMode});

  final ThemeMode themeMode;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isSelected = <bool>[
      themeMode == ThemeMode.system,
      themeMode == ThemeMode.light,
      themeMode == ThemeMode.dark,
    ];
    return ToggleButtons(
      isSelected: isSelected,
      onPressed: (int newIndex) {
        if (newIndex == ThemeMode.system.index) {
          ref.read(Settings.themeModeProvider.notifier).set(newIndex);
        } else if (newIndex == ThemeMode.light.index) {
          ref.read(Settings.themeModeProvider.notifier).set(newIndex);
        } else {
          ref.read(Settings.themeModeProvider.notifier).set(newIndex);
        }
      },
      borderRadius: const BorderRadius.all(Radius.circular(8)),
      selectedBorderColor: Colors.blue[700],
      selectedColor: Colors.white,
      fillColor: Colors.blue[200],
      color: Colors.blue[400],
      children: const <Widget>[
        Icon(Icons.phone_iphone),
        Icon(Icons.wb_sunny),
        Icon(Icons.bedtime),
      ],
    );
  }
}

// ignore: unused_element
class _SchemeColorBox extends StatelessWidget {
  const _SchemeColorBox({
    super.key,
    required this.color,
    this.height = 24,
    this.width = 24,
    this.borderRadius = 4,
    this.padding = const EdgeInsets.all(3),
  });

  final Color color;
  final double height;
  final double width;
  final double borderRadius;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: Container(
        height: height,
        width: width,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.all(Radius.circular(borderRadius)),
        ),
      ),
    );
  }
}

class _ColorCard extends StatefulWidget {
  const _ColorCard({
    super.key,
    required this.label,
    required this.color,
    required this.textColor,
    this.shadowColor,
    this.size,
    this.elevation,
  });

  final String label;
  final Color color;
  final Color textColor;
  final Color? shadowColor;
  final Size? size;

  /// Default to 0 if not provided.
  final double? elevation;

  @override
  State<_ColorCard> createState() => _ColorCardState();
}

class _ColorCardState extends State<_ColorCard> {
  late String hexCode;

  @override
  void initState() {
    super.initState();
  }

  @override
  void didUpdateWidget(covariant _ColorCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.color != oldWidget.color) {
      hexCode = widget.color.hexCode;
    }
  }

  @override
  Widget build(BuildContext context) {
    final Size mediaSize = MediaQuery.sizeOf(context);
    final bool isPhone = mediaSize.width < 600 || mediaSize.height < 700;
    final double fontSize = isPhone ? 10 : 11;
    final Size effectiveSize =
        widget.size ?? (isPhone ? const Size(74, 54) : const Size(86, 58));

    final String hexCode = widget.color.hexCode;

    return RepaintBoundary(
      child: SizedBox(
        width: effectiveSize.width,
        height: effectiveSize.height,
        child: Tooltip(
          waitDuration: const Duration(milliseconds: 700),
          message:
              'ColorHex #$hexCode.'
              '\nTap to copy color to Clipboard.',
          child: Card(
            elevation: widget.elevation ?? 0,
            surfaceTintColor: Colors.transparent,
            shadowColor: widget.shadowColor,
            margin: EdgeInsets.zero,
            clipBehavior: Clip.antiAlias,
            color: widget.color,
            child: InkWell(
              hoverColor: Colors.transparent,
              onTap: () {
                // unawaited(copyColorToClipboard(context, widget.color));
              },
              child: Center(
                child: Text(
                  widget.label,
                  style: TextStyle(color: widget.textColor, fontSize: fontSize),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class DevDraggableButtonOverlay extends StatefulWidget {
  const DevDraggableButtonOverlay({super.key});

  @override
  State<DevDraggableButtonOverlay> createState() =>
      _DevDraggableButtonOverlayState();
}

class _DevDraggableButtonOverlayState extends State<DevDraggableButtonOverlay> {
  OverlayEntry? _overlayEntry;
  Offset position = const Offset(320, 150);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _insertOverlay());
  }

  void _insertOverlay() {
    if (_overlayEntry != null) return;
    _overlayEntry = OverlayEntry(
      builder: (context) {
        return Positioned(
          left: position.dx,
          top: position.dy,
          child: Draggable(
            feedback: _buildButton(opacity: 0.7),
            childWhenDragging: Container(),
            onDragEnd: (details) {
              setState(() {
                position = details.offset;
                _overlayEntry?.markNeedsBuild();
              });
            },
            child: _buildButton(),
          ),
        );
      },
    );

    Overlay.of(context).insert(_overlayEntry!);
  }

  Widget _buildButton({double opacity = 1}) {
    return Opacity(
      opacity: opacity,
      child: FloatingActionButton.small(
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => const DevShowcaseScreen(),
            ),
          );
        },
        child: const Icon(Icons.settings),
      ),
    );
  }

  @override
  void dispose() {
    _overlayEntry?.remove();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return const SizedBox.shrink();
  }
}

class ShowColorSchemeColors extends StatelessWidget {
  const ShowColorSchemeColors({
    super.key,
    this.onBackgroundColor,
    this.showTitle = true,
  });

  ///
  /// Some of the theme colors may have semi transparent fill color. To compute
  /// a legible text color for the sum when it shown on a background color, we
  /// need to alpha merge it with background and we need the exact background
  /// color it is drawn on for that. If not passed in from parent, it is
  /// assumed to be drawn on card color, which usually is close enough.
  final Color? onBackgroundColor;

  final bool showTitle;

  // Return true if the color is light, meaning it needs dark text for contrast.
  static bool _isLight(final Color color) =>
      ThemeData.estimateBrightnessForColor(color) == Brightness.light;

  // Return true if the color is dark, meaning it needs light text for contrast.
  static bool _isDark(final Color color) =>
      ThemeData.estimateBrightnessForColor(color) == Brightness.dark;

  // On color used when a theme color property does not have a theme onColor.
  static Color _onColor(final Color color, final Color bg) =>
      _isLight(Color.alphaBlend(color, bg)) ? Colors.black : Colors.white;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme colorScheme = theme.colorScheme;
    final bool isDark = colorScheme.brightness == Brightness.dark;
    final bool useMaterial3 = theme.useMaterial3;
    final TextStyle headerStyle = theme.textTheme.titleMedium!;

    final Size mediaSize = MediaQuery.sizeOf(context);
    final bool isPhone = mediaSize.width < 600 || mediaSize.height < 700;
    final double spacing = isPhone ? 3 : 6;

    // Grab the card border from the theme card shape
    ShapeBorder? border = theme.cardTheme.shape;
    // If we had one, copy in a border side to it.
    if (border is RoundedRectangleBorder) {
      border = border.copyWith(
        side: BorderSide(
          color: theme.dividerColor,
          width: 1,
        ),
      );
      // If
    } else {
      // If border was null, make one matching Card default, but with border
      // side, if it was not null, we leave it as it was.
      border ??= RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(useMaterial3 ? 12 : 4)),
        side: BorderSide(
          color: theme.dividerColor,
          width: 1,
        ),
      );
    }

    // Get effective background color.
    final Color background =
        onBackgroundColor ?? theme.cardTheme.color ?? theme.cardColor;

    // Warning label for scaffold background when it uses to much blend.
    final String surfaceTooHigh = isDark
        ? _isLight(theme.colorScheme.surface)
              ? '\nTOO HIGH'
              : ''
        : _isDark(theme.colorScheme.surface)
        ? '\nTOO HIGH'
        : '';

    // if it did not have one, but retains in ambient themed border radius.
    return Theme(
      data: theme.copyWith(
        cardTheme: CardTheme.of(context).copyWith(
          elevation: 0,
          shape: border,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          if (showTitle)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Text('ColorScheme colors', style: headerStyle),
            ),
          Wrap(
            alignment: WrapAlignment.start,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: spacing,
            runSpacing: spacing,
            children: <Widget>[
              _ColorCard(
                label: 'Primary',
                color: colorScheme.primary,
                textColor: colorScheme.onPrimary,
              ),
              _ColorCard(
                label: 'on\nPrimary',
                color: colorScheme.onPrimary,
                textColor: colorScheme.primary,
              ),
              _ColorCard(
                label: 'Primary\nContainer',
                color: colorScheme.primaryContainer,
                textColor: colorScheme.onPrimaryContainer,
              ),
              _ColorCard(
                label: 'on\nPrimary\nContainer',
                color: colorScheme.onPrimaryContainer,
                textColor: colorScheme.primaryContainer,
              ),
              _ColorCard(
                label: 'Primary\nFixed',
                color: colorScheme.primaryFixed,
                textColor: colorScheme.onPrimaryFixed,
              ),
              _ColorCard(
                label: 'on\nPrimary\nFixed',
                color: colorScheme.onPrimaryFixed,
                textColor: colorScheme.primaryFixed,
              ),
              _ColorCard(
                label: 'Primary\nFixedDim',
                color: colorScheme.primaryFixedDim,
                textColor: colorScheme.onPrimaryFixedVariant,
              ),
              _ColorCard(
                label: 'on\nPrimary\nFixedVariant',
                color: colorScheme.onPrimaryFixedVariant,
                textColor: colorScheme.primaryFixedDim,
              ),
              _ColorCard(
                label: 'Secondary',
                color: colorScheme.secondary,
                textColor: colorScheme.onSecondary,
              ),
              _ColorCard(
                label: 'on\nSecondary',
                color: colorScheme.onSecondary,
                textColor: colorScheme.secondary,
              ),
              _ColorCard(
                label: 'Secondary\nContainer',
                color: colorScheme.secondaryContainer,
                textColor: colorScheme.onSecondaryContainer,
              ),
              _ColorCard(
                label: 'on\nSecondary\nContainer',
                color: colorScheme.onSecondaryContainer,
                textColor: colorScheme.secondaryContainer,
              ),
              _ColorCard(
                label: 'Secondary\nFixed',
                color: colorScheme.secondaryFixed,
                textColor: colorScheme.onSecondaryFixed,
              ),
              _ColorCard(
                label: 'on\nSecondary\nFixed',
                color: colorScheme.onSecondaryFixed,
                textColor: colorScheme.secondaryFixed,
              ),
              _ColorCard(
                label: 'Secondary\nFixedDim',
                color: colorScheme.secondaryFixedDim,
                textColor: colorScheme.onSecondaryFixedVariant,
              ),
              _ColorCard(
                label: 'on\nSecondary\nFixedVariant',
                color: colorScheme.onSecondaryFixedVariant,
                textColor: colorScheme.secondaryFixedDim,
              ),
              _ColorCard(
                label: 'Tertiary',
                color: colorScheme.tertiary,
                textColor: colorScheme.onTertiary,
              ),
              _ColorCard(
                label: 'on\nTertiary',
                color: colorScheme.onTertiary,
                textColor: colorScheme.tertiary,
              ),
              _ColorCard(
                label: 'Tertiary\nContainer',
                color: colorScheme.tertiaryContainer,
                textColor: colorScheme.onTertiaryContainer,
              ),
              _ColorCard(
                label: 'on\nTertiary\nContainer',
                color: colorScheme.onTertiaryContainer,
                textColor: colorScheme.tertiaryContainer,
              ),
              _ColorCard(
                label: 'Tertiary\nFixed',
                color: colorScheme.tertiaryFixed,
                textColor: colorScheme.onTertiaryFixed,
              ),
              _ColorCard(
                label: 'on\nTertiary\nFixed',
                color: colorScheme.onTertiaryFixed,
                textColor: colorScheme.tertiaryFixed,
              ),
              _ColorCard(
                label: 'Tertiary\nFixedDim',
                color: colorScheme.tertiaryFixedDim,
                textColor: colorScheme.onTertiaryFixedVariant,
              ),
              _ColorCard(
                label: 'on\nTertiary\nFixedVariant',
                color: colorScheme.onTertiaryFixedVariant,
                textColor: colorScheme.tertiaryFixedDim,
              ),
              _ColorCard(
                label: 'Error',
                color: colorScheme.error,
                textColor: colorScheme.onError,
              ),
              _ColorCard(
                label: 'on\nError',
                color: colorScheme.onError,
                textColor: colorScheme.error,
              ),
              _ColorCard(
                label: 'Error\nContainer',
                color: colorScheme.errorContainer,
                textColor: colorScheme.onErrorContainer,
              ),
              _ColorCard(
                label: 'on\nError\nContainer',
                color: colorScheme.onErrorContainer,
                textColor: colorScheme.errorContainer,
              ),
              _ColorCard(
                label: 'Surface$surfaceTooHigh',
                color: colorScheme.surface,
                textColor: colorScheme.onSurface,
              ),
              _ColorCard(
                label: 'on\nSurface',
                color: colorScheme.onSurface,
                textColor: colorScheme.surface,
              ),
              _ColorCard(
                label: 'Surface\nDim',
                color: colorScheme.surfaceDim,
                textColor: colorScheme.onSurface,
              ),
              _ColorCard(
                label: 'Surface\nBright',
                color: colorScheme.surfaceBright,
                textColor: colorScheme.onSurface,
              ),
              _ColorCard(
                label: 'Surface\nContainer\nLowest',
                color: colorScheme.surfaceContainerLowest,
                textColor: colorScheme.onSurface,
              ),
              _ColorCard(
                label: 'Surface\nContainer\nLow',
                color: colorScheme.surfaceContainerLow,
                textColor: colorScheme.onSurface,
              ),
              _ColorCard(
                label: 'Surface\nContainer',
                color: colorScheme.surfaceContainer,
                textColor: colorScheme.onSurface,
              ),
              _ColorCard(
                label: 'Surface\nContainer\nHigh',
                color: colorScheme.surfaceContainerHigh,
                textColor: colorScheme.onSurface,
              ),
              _ColorCard(
                label: 'Surface\nContainer\nHighest',
                color: colorScheme.surfaceContainerHighest,
                textColor: colorScheme.onSurface,
              ),
              _ColorCard(
                label: 'onSurface\nVariant',
                color: colorScheme.onSurfaceVariant,
                textColor: colorScheme.surface,
              ),
              _ColorCard(
                label: 'Outline',
                color: colorScheme.outline,
                textColor: _onColor(colorScheme.outline, background),
              ),
              _ColorCard(
                label: 'Outline\nVariant',
                color: colorScheme.outlineVariant,
                textColor: _onColor(colorScheme.outlineVariant, background),
              ),
              _ColorCard(
                label: 'Shadow',
                color: colorScheme.shadow,
                textColor: _onColor(colorScheme.shadow, background),
              ),
              _ColorCard(
                label: 'Scrim',
                color: colorScheme.scrim,
                textColor: _onColor(colorScheme.shadow, background),
              ),
              _ColorCard(
                label: 'Inverse\nSurface',
                color: colorScheme.inverseSurface,
                textColor: colorScheme.onInverseSurface,
              ),
              _ColorCard(
                label: 'onInverse\nSurface',
                color: colorScheme.onInverseSurface,
                textColor: colorScheme.inverseSurface,
              ),
              _ColorCard(
                label: 'Inverse\nPrimary',
                color: colorScheme.inversePrimary,
                textColor: colorScheme.inverseSurface,
              ),
              _ColorCard(
                label: 'Surface\nTint',
                color: colorScheme.surfaceTint,
                textColor: colorScheme.onPrimary,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class ShowThemeDataColors extends StatelessWidget {
  const ShowThemeDataColors({
    super.key,
    this.onBackgroundColor,
    this.showTitle = true,
  });

  /// The color of the background the color widget are being drawn on.
  ///
  /// Some of the theme colors may have semi-transparent fill color. To compute
  /// a legible text color for the sum when it shown on a background color, we
  /// need to alpha merge it with background and we need the exact background
  /// color it is drawn on for that. If not passed in from parent, it is
  /// assumed to be drawn on card color, which usually is close enough.
  final Color? onBackgroundColor;

  /// Show the title.
  ///
  /// Defaults to true.
  final bool showTitle;

  // Return true if the color is light, meaning it needs dark text for contrast.
  static bool _isLight(final Color color) =>
      ThemeData.estimateBrightnessForColor(color) == Brightness.light;

  // Return true if the color is dark, meaning it needs light text for contrast.
  static bool _isDark(final Color color) =>
      ThemeData.estimateBrightnessForColor(color) == Brightness.dark;

  // On color used when a theme color property does not have a theme onColor.
  static Color _onColor(final Color color, final Color background) =>
      _isLight(Color.alphaBlend(color, background))
      ? Colors.black
      : Colors.white;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme colorScheme = theme.colorScheme;
    final bool isDark = colorScheme.brightness == Brightness.dark;
    final bool useMaterial3 = theme.useMaterial3;

    final Size mediaSize = MediaQuery.sizeOf(context);
    final bool isPhone = mediaSize.width < 600 || mediaSize.height < 700;
    final double spacing = isPhone ? 3 : 6;

    // Grab the card border from the theme card shape
    ShapeBorder? border = theme.cardTheme.shape;
    // If we had one, copy in a border side to it.
    if (border is RoundedRectangleBorder) {
      border = border.copyWith(
        side: BorderSide(
          color: theme.dividerColor,
          width: 1,
        ),
      );
    } else {
      // If border was null, make one matching Card default, but with border
      // side, if it was not null, we leave it as it was.
      border ??= RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(useMaterial3 ? 12 : 4)),
        side: BorderSide(
          color: theme.dividerColor,
          width: 1,
        ),
      );
    }

    // Get effective background color.
    final Color background =
        onBackgroundColor ?? theme.cardTheme.color ?? theme.cardColor;

    // Warning label for scaffold background when it uses to much blend.
    final String scaffoldTooHigh = isDark
        ? _isLight(theme.scaffoldBackgroundColor)
              ? '\nTOO HIGH'
              : ''
        : _isDark(theme.scaffoldBackgroundColor)
        ? '\nTOO HIGH'
        : '';
    // Warning label for scaffold background when it uses to much blend.
    final String surfaceTooHigh = isDark
        ? _isLight(theme.colorScheme.surface)
              ? '\nTOO HIGH'
              : ''
        : _isDark(theme.colorScheme.surface)
        ? '\nTOO HIGH'
        : '';

    // Warning label for scaffold background when it uses to much blend.
    final String backTooHigh = isDark
        ? _isLight(theme.colorScheme.surface)
              ? '\nTOO HIGH'
              : ''
        : _isDark(theme.colorScheme.surface)
        ? '\nTOO HIGH'
        : '';

    // Wrap this widget branch in a custom theme where card has a border outline
    // if it did not have one, but retains in ambient themed border radius.
    return Theme(
      data: theme.copyWith(
        cardTheme: CardTheme.of(context).copyWith(
          elevation: 0,
          shape: border,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          if (showTitle)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Text(
                'ThemeData Colors',
                style: theme.textTheme.titleMedium,
              ),
            ),
          Wrap(
            spacing: spacing,
            runSpacing: spacing,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: <Widget>[
              _ColorCard(
                label: 'Primary\nColor',
                color: theme.primaryColor,
                textColor: _onColor(theme.primaryColor, background),
              ),
              _ColorCard(
                label: 'Primary\nDark',
                color: theme.primaryColorDark,
                textColor: _onColor(theme.primaryColorDark, background),
              ),
              _ColorCard(
                label: 'Primary\nLight',
                color: theme.primaryColorLight,
                textColor: _onColor(theme.primaryColorLight, background),
              ),
              _ColorCard(
                label: 'Secondary\nHeader',
                color: theme.secondaryHeaderColor,
                textColor: _onColor(theme.secondaryHeaderColor, background),
              ),
              _ColorCard(
                label: 'Canvas$backTooHigh',
                color: theme.canvasColor,
                textColor: _onColor(theme.canvasColor, background),
              ),
              _ColorCard(
                label: 'Card$surfaceTooHigh',
                color: theme.cardColor,
                textColor: _onColor(theme.cardColor, background),
              ),
              _ColorCard(
                label: 'Scaffold\nBackground$scaffoldTooHigh',
                color: theme.scaffoldBackgroundColor,
                textColor: _onColor(theme.scaffoldBackgroundColor, background),
              ),
              _ColorCard(
                label: 'Divider\nColor',
                color: theme.dividerColor,
                textColor: _onColor(theme.dividerColor, background),
              ),
              _ColorCard(
                label: 'Disabled\nColor',
                color: theme.disabledColor,
                textColor: _onColor(theme.disabledColor, background),
              ),
              _ColorCard(
                label: 'Hover\nColor',
                color: theme.hoverColor,
                textColor: _onColor(theme.hoverColor, background),
              ),
              _ColorCard(
                label: 'Focus\nColor',
                color: theme.focusColor,
                textColor: _onColor(theme.focusColor, background),
              ),
              _ColorCard(
                label: 'Highlight\nColor',
                color: theme.highlightColor,
                textColor: _onColor(theme.highlightColor, background),
              ),
              _ColorCard(
                label: 'Splash\nColor',
                color: theme.splashColor,
                textColor: _onColor(theme.splashColor, background),
              ),
              _ColorCard(
                label: 'Shadow\nColor',
                color: theme.shadowColor,
                textColor: _onColor(theme.shadowColor, background),
              ),
              _ColorCard(
                label: 'Hint\nColor',
                color: theme.hintColor,
                textColor: _onColor(theme.hintColor, background),
              ),
              _ColorCard(
                label: 'Unselected\nWidget',
                color: theme.unselectedWidgetColor,
                textColor: _onColor(theme.unselectedWidgetColor, background),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class ShowSubThemeColors extends StatelessWidget {
  const ShowSubThemeColors({
    super.key,
    this.onBackgroundColor,
    this.showTitle = true,
  });

  /// The color of the background the color widget are being drawn on.
  ///
  /// Some of the theme colors may have semi transparent fill color. To compute
  /// a legible text color for the sum when it shown on a background color, we
  /// need to alpha merge it with background and we need the exact background
  /// color it is drawn on for that. If not passed in from parent, it is
  /// assumed to be drawn on card color, which usually is close enough.
  final Color? onBackgroundColor;

  /// Show title for the sub-theme colors
  final bool showTitle;

  // Return true if the color is light, meaning it needs dark text for contrast.
  static bool _isLight(final Color color) =>
      ThemeData.estimateBrightnessForColor(color) == Brightness.light;

  // On color used when a theme color property does not have a theme onColor.
  static Color _onColor(final Color color, final Color bg) =>
      _isLight(Color.alphaBlend(color, bg)) ? Colors.black : Colors.white;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme colorScheme = theme.colorScheme;
    final bool isDark = colorScheme.brightness == Brightness.dark;
    final bool useMaterial3 = theme.useMaterial3;

    final Size mediaSize = MediaQuery.sizeOf(context);
    final bool isPhone = mediaSize.width < 600 || mediaSize.height < 700;
    final double spacing = isPhone ? 3 : 6;

    // Get effective background color.
    final Color background =
        onBackgroundColor ?? theme.cardTheme.color ?? theme.cardColor;
    // Grab the card border from the theme card shape
    ShapeBorder? border = theme.cardTheme.shape;
    // If we had one, copy in a border side to it.
    if (border is RoundedRectangleBorder) {
      border = border.copyWith(
        side: BorderSide(
          color: theme.dividerColor,
          width: 1,
        ),
      );
      // If
    } else {
      // If border was null, make one matching Card default, but with border
      // side, if it was not null, we leave it as it was.
      border ??= RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(useMaterial3 ? 12 : 4)),
        side: BorderSide(
          color: theme.dividerColor,
          width: 1,
        ),
      );
    }

    // Get the themed or default color of all shown components' colors.
    final Color elevatedButtonColor =
        theme.elevatedButtonTheme.style?.backgroundColor?.resolve(
          <WidgetState>{},
        ) ??
        (useMaterial3 ? colorScheme.surface : colorScheme.primary);
    final Color elevatedForegroundButtonColor =
        theme.elevatedButtonTheme.style?.foregroundColor?.resolve(
          <WidgetState>{},
        ) ??
        (useMaterial3 ? colorScheme.primary : colorScheme.onPrimary);
    final Color filledButtonColor =
        theme.filledButtonTheme.style?.backgroundColor?.resolve(
          <WidgetState>{},
        ) ??
        colorScheme.primary;
    final Color tonalButtonColor =
        theme.filledButtonTheme.style?.backgroundColor?.resolve(
          <WidgetState>{},
        ) ??
        colorScheme.secondaryContainer;
    final Color outlinedButtonColor =
        theme.outlinedButtonTheme.style?.foregroundColor?.resolve(
          <WidgetState>{},
        ) ??
        colorScheme.primary;
    final Color textButtonColor =
        theme.textButtonTheme.style?.foregroundColor?.resolve(
          <WidgetState>{},
        ) ??
        colorScheme.primary;
    //
    final Color toggleButtonsColor =
        theme.toggleButtonsTheme.color ?? colorScheme.primary;
    final Color segmentedButtonColor =
        theme.segmentedButtonTheme.style?.backgroundColor?.resolve(
          <WidgetState>{WidgetState.selected},
        ) ??
        colorScheme.secondaryContainer;
    final Color segmentedButtonForegroundColor =
        theme.segmentedButtonTheme.style?.foregroundColor?.resolve(
          <WidgetState>{WidgetState.selected},
        ) ??
        colorScheme.onSecondaryContainer;
    //
    final Color floatingActionButtonColor =
        theme.floatingActionButtonTheme.backgroundColor ??
        (theme.useMaterial3
            ? colorScheme.primaryContainer
            : colorScheme.secondary);
    final Color onFloatingActionButtonColor =
        theme.floatingActionButtonTheme.foregroundColor ??
        (useMaterial3
            ? theme.colorScheme.onPrimaryContainer
            : _onColor(floatingActionButtonColor, background));
    final Color chipColor =
        theme.chipTheme.backgroundColor ?? colorScheme.primary;
    //
    final Color switchColor =
        (theme.useMaterial3
            ? theme.switchTheme.trackColor?.resolve(<WidgetState>{
                WidgetState.selected,
              })
            : theme.switchTheme.thumbColor?.resolve(<WidgetState>{
                WidgetState.selected,
              })) ??
        (theme.useMaterial3 ? colorScheme.primary : colorScheme.secondary);
    final Color checkboxColor =
        theme.checkboxTheme.fillColor?.resolve(<WidgetState>{
          WidgetState.selected,
        }) ??
        (theme.useMaterial3 ? colorScheme.primary : colorScheme.secondary);
    final Color radioColor =
        theme.radioTheme.fillColor?.resolve(<WidgetState>{
          WidgetState.selected,
        }) ??
        (theme.useMaterial3 ? colorScheme.primary : colorScheme.secondary);
    //
    final Color circleAvatarColor = useMaterial3
        ? theme.colorScheme.primaryContainer
        : theme.primaryColorDark;
    final Color onCircleAvatarColor = useMaterial3
        ? theme.colorScheme.onPrimaryContainer
        : _onColor(circleAvatarColor, background);
    //
    final Decoration? tooltipDecoration = theme.tooltipTheme.decoration;
    final Color tooltipColor = tooltipDecoration is BoxDecoration
        ? tooltipDecoration.color ??
              (isDark
                  ? Colors.white.withValues(alpha: 0.9)
                  : Colors.grey[700]!.withValues(alpha: 0.9))
        : (isDark
              ? Colors.white.withValues(alpha: 0.9)
              : Colors.grey[700]!.withValues(alpha: 0.9));

    //
    final Color inputDecoratorColor = theme.inputDecorationTheme.filled
        ? theme.inputDecorationTheme.fillColor ??
              (useMaterial3
                  ? colorScheme.surfaceContainerHighest
                  : isDark
                  ? const Color(0x1AFFFFFF)
                  : const Color(0x0A000000))
        : Colors.transparent;
    //
    final Color appBarColor =
        theme.appBarTheme.backgroundColor ??
        (isDark ? colorScheme.surface : colorScheme.primary);
    final Color tabBarColor =
        theme.tabBarTheme.labelColor ??
        (isDark ? colorScheme.onSurface : colorScheme.onPrimary);
    //
    final Color bottomNavBarColor =
        theme.bottomNavigationBarTheme.backgroundColor ?? colorScheme.surface;
    final Color bottomNavBarItemColor =
        theme.bottomNavigationBarTheme.selectedItemColor ??
        (isDark ? colorScheme.secondary : colorScheme.primary);

    final Color navigationBarColor =
        theme.navigationBarTheme.backgroundColor ??
        (useMaterial3
            ? colorScheme.surfaceContainer
            : ElevationOverlay.colorWithOverlay(
                colorScheme.surface,
                colorScheme.onSurface,
                3.0,
              ));
    final Color navigationBarItemColor =
        theme.navigationBarTheme.iconTheme?.resolve(<WidgetState>{
          WidgetState.selected,
        })?.color ??
        (useMaterial3
            ? colorScheme.onSecondaryContainer
            : colorScheme.onSurface);
    final Color navigationBarIndicatorColor =
        theme.navigationBarTheme.indicatorColor ??
        (useMaterial3
            ? colorScheme.secondaryContainer
            : colorScheme.secondary.withValues(alpha: .24));
    final Color navigationRailColor =
        theme.navigationRailTheme.backgroundColor ?? colorScheme.surface;
    final Color navigationRailItemColor =
        theme.navigationRailTheme.selectedIconTheme?.color ??
        (useMaterial3 ? colorScheme.onSecondaryContainer : colorScheme.primary);
    final Color navigationRailIndicatorColor =
        theme.navigationRailTheme.indicatorColor ??
        (useMaterial3
            ? colorScheme.onSecondaryContainer
            : colorScheme.secondary.withValues(alpha: .24));
    final Color defaultSnackBackgroundColor = isDark
        ? colorScheme.onSurface
        : Color.alphaBlend(
            colorScheme.onSurface.withValues(alpha: 0.80),
            colorScheme.surface,
          );
    final Color snackBarColor =
        theme.snackBarTheme.backgroundColor ?? defaultSnackBackgroundColor;
    final Color snackForeground =
        theme.snackBarTheme.contentTextStyle?.color ??
        (ThemeData.estimateBrightnessForColor(snackBarColor) == Brightness.light
            ? Colors.black
            : Colors.white);
    //
    final Color textColor =
        theme.textTheme.titleMedium?.color ??
        (isDark ? Colors.white : Colors.black);
    final Color primTextColor =
        theme.primaryTextTheme.titleMedium?.color ??
        (ThemeData.estimateBrightnessForColor(colorScheme.primary) ==
                Brightness.dark
            ? Colors.white
            : Colors.black);

    // Wrap this widget branch in a custom theme where card has a border outline
    // if it did not have one, but retains in ambient themed border radius.
    return Theme(
      data: theme.copyWith(
        cardTheme: CardTheme.of(context).copyWith(
          elevation: 0,
          shape: border,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          if (showTitle)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Text(
                'Component colors',
                style: theme.textTheme.titleMedium,
              ),
            ),
          Wrap(
            alignment: WrapAlignment.start,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: spacing,
            runSpacing: spacing,
            children: <Widget>[
              _ColorCard(
                label: 'Elevated\nButton',
                color: elevatedButtonColor,
                textColor: elevatedForegroundButtonColor,
                elevation: useMaterial3 ? 2 : null,
                shadowColor: Colors.transparent,
              ),
              _ColorCard(
                label: 'Filled\nButton',
                color: filledButtonColor,
                textColor: _onColor(filledButtonColor, background),
              ),
              _ColorCard(
                label: 'Tonal\nButton',
                color: tonalButtonColor,
                textColor: _onColor(tonalButtonColor, background),
              ),
              _ColorCard(
                label: 'Outlined\nButton',
                color: colorScheme.surface,
                textColor: outlinedButtonColor,
              ),
              _ColorCard(
                label: 'Text\nButton',
                color: colorScheme.surface,
                textColor: textButtonColor,
              ),
              _ColorCard(
                label: 'Segmented\nButton',
                color: segmentedButtonColor,
                textColor: segmentedButtonForegroundColor,
              ),
              _ColorCard(
                label: 'Toggle\nButtons',
                color: toggleButtonsColor,
                textColor: _onColor(toggleButtonsColor, background),
              ),
              _ColorCard(
                label: 'Floating\nAction\nButton',
                color: floatingActionButtonColor,
                textColor: onFloatingActionButtonColor,
              ),
              _ColorCard(
                label: 'Chip',
                color: chipColor,
                textColor: _onColor(chipColor, background),
              ),
              _ColorCard(
                label: 'Switch',
                color: switchColor,
                textColor: _onColor(switchColor, background),
              ),
              _ColorCard(
                label: 'Checkbox',
                color: checkboxColor,
                textColor: _onColor(checkboxColor, background),
              ),
              _ColorCard(
                label: 'Radio',
                color: radioColor,
                textColor: _onColor(radioColor, background),
              ),
              _ColorCard(
                label: 'Circle\nAvatar',
                color: circleAvatarColor,
                textColor: onCircleAvatarColor,
              ),
              _ColorCard(
                label: 'Tooltip',
                color: tooltipColor,
                textColor: _onColor(tooltipColor, background),
              ),
              _ColorCard(
                label: 'Input\nDecorator',
                color: inputDecoratorColor,
                textColor: _onColor(inputDecoratorColor, background),
              ),
              _ColorCard(
                label: 'AppBar',
                color: appBarColor,
                textColor: _onColor(appBarColor, background),
              ),
              _ColorCard(
                label: 'TabBar\nItem',
                color: tabBarColor,
                textColor: _onColor(tabBarColor, background),
              ),
              _ColorCard(
                label: 'Bottom\nNaviBar\nBackground',
                color: bottomNavBarColor,
                textColor: _onColor(bottomNavBarColor, background),
              ),
              _ColorCard(
                label: 'Bottom\nNaviBar\nSelected',
                color: bottomNavBarItemColor,
                textColor: _onColor(bottomNavBarItemColor, background),
              ),
              _ColorCard(
                label: 'Navigation\nBar\nBackground',
                color: navigationBarColor,
                textColor: _onColor(navigationBarColor, background),
              ),
              _ColorCard(
                label: 'Navigation\nBar\nSelected',
                color: navigationBarItemColor,
                textColor: _onColor(navigationBarItemColor, background),
              ),
              _ColorCard(
                label: 'Navigation\nBar\nIndicator',
                color: navigationBarIndicatorColor,
                textColor: _onColor(navigationBarIndicatorColor, background),
              ),
              _ColorCard(
                label: 'Navigation\nRail\nBackground',
                color: navigationRailColor,
                textColor: _onColor(navigationRailColor, background),
              ),
              _ColorCard(
                label: 'Navigation\nRail\nSelected',
                color: navigationRailItemColor,
                textColor: _onColor(navigationRailItemColor, background),
              ),
              _ColorCard(
                label: 'Navigation\nRail\nIndicator',
                color: navigationRailIndicatorColor,
                textColor: _onColor(navigationRailIndicatorColor, background),
              ),
              _ColorCard(
                label: 'SnackBar\nBackground',
                color: snackBarColor,
                textColor: snackForeground,
              ),
              _ColorCard(
                label: 'Card',
                color: theme.cardColor,
                textColor: colorScheme.onSurface,
              ),
              _ColorCard(
                label: 'Text\nTheme',
                color: textColor,
                textColor: _onColor(textColor, background),
              ),
              _ColorCard(
                label: 'PrimaryText\nTheme',
                color: primTextColor,
                textColor: _onColor(primTextColor, background),
              ),
              _ColorCard(
                label: 'Disabled\nColor',
                color: theme.disabledColor,
                textColor: _onColor(theme.disabledColor, background),
              ),
              _ColorCard(
                label: 'Hover\nColor',
                color: theme.hoverColor,
                textColor: _onColor(theme.hoverColor, background),
              ),
              _ColorCard(
                label: 'Focus\nColor',
                color: theme.focusColor,
                textColor: _onColor(theme.focusColor, background),
              ),
              _ColorCard(
                label: 'Highlight\nColor',
                color: theme.highlightColor,
                textColor: _onColor(theme.highlightColor, background),
              ),
              _ColorCard(
                label: 'Splash\nColor',
                color: theme.splashColor,
                textColor: _onColor(theme.splashColor, background),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class ColorPaletteColumns extends ConsumerWidget {
  const ColorPaletteColumns({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final usedTheme = UsedTheme.fromIndex(
      ref.watch(Settings.usedThemeProvider),
    );

    final lightScheme = usedTheme.lightScheme;
    final darkScheme = usedTheme.darkScheme;

    final lightTheme = ThemeData(
      colorScheme: lightScheme,
    );
    final darkTheme = ThemeData(
      colorScheme: darkScheme,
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

    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        if (constraints.maxWidth < 300) {
          return SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: 10),
                schemeLabel('Light '),
                schemeView(lightTheme),
                const SizedBox(height: 10),
                const SizedBox(height: 10),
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
    );
  }
}

class ColorSchemeWidget extends StatelessWidget {
  const ColorSchemeWidget({
    super.key,
    required this.colorScheme,
  });

  final ColorScheme colorScheme;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ColorGroupWidget(
          children: [
            ColorChipWidget(
              label: 'primary',
              color: colorScheme.primary,
              onColor: colorScheme.onPrimary,
            ),
            ColorChipWidget(
              label: 'onPrimary',
              color: colorScheme.onPrimary,
              onColor: colorScheme.primary,
            ),
            ColorChipWidget(
              label: 'primaryContainer',
              color: colorScheme.primaryContainer,
              onColor: colorScheme.onPrimaryContainer,
            ),
            ColorChipWidget(
              label: 'onPrimaryContainer',
              color: colorScheme.onPrimaryContainer,
              onColor: colorScheme.primaryContainer,
            ),
          ],
        ),
        const SizedBox(height: 10),
        ColorGroupWidget(
          children: [
            ColorChipWidget(
              label: 'primaryFixed',
              color: colorScheme.primaryFixed,
              onColor: colorScheme.onPrimaryFixed,
            ),
            ColorChipWidget(
              label: 'onPrimaryFixed',
              color: colorScheme.onPrimaryFixed,
              onColor: colorScheme.primaryFixed,
            ),
            ColorChipWidget(
              label: 'primaryFixedDim',
              color: colorScheme.primaryFixedDim,
              onColor: colorScheme.onPrimaryFixedVariant,
            ),
            ColorChipWidget(
              label: 'onPrimaryFixedVariant',
              color: colorScheme.onPrimaryFixedVariant,
              onColor: colorScheme.primaryFixedDim,
            ),
          ],
        ),
        const SizedBox(height: 10),
        ColorGroupWidget(
          children: [
            ColorChipWidget(
              label: 'secondary',
              color: colorScheme.secondary,
              onColor: colorScheme.onSecondary,
            ),
            ColorChipWidget(
              label: 'onSecondary',
              color: colorScheme.onSecondary,
              onColor: colorScheme.secondary,
            ),
            ColorChipWidget(
              label: 'secondaryContainer',
              color: colorScheme.secondaryContainer,
              onColor: colorScheme.onSecondaryContainer,
            ),
            ColorChipWidget(
              label: 'onSecondaryContainer',
              color: colorScheme.onSecondaryContainer,
              onColor: colorScheme.secondaryContainer,
            ),
          ],
        ),
        const SizedBox(height: 10),
        ColorGroupWidget(
          children: [
            ColorChipWidget(
              label: 'secondaryFixed',
              color: colorScheme.secondaryFixed,
              onColor: colorScheme.onSecondaryFixed,
            ),
            ColorChipWidget(
              label: 'onSecondaryFixed',
              color: colorScheme.onSecondaryFixed,
              onColor: colorScheme.secondaryFixed,
            ),
            ColorChipWidget(
              label: 'secondaryFixedDim',
              color: colorScheme.secondaryFixedDim,
              onColor: colorScheme.onSecondaryFixedVariant,
            ),
            ColorChipWidget(
              label: 'onSecondaryFixedVariant',
              color: colorScheme.onSecondaryFixedVariant,
              onColor: colorScheme.secondaryFixedDim,
            ),
          ],
        ),
        const SizedBox(height: 10),
        ColorGroupWidget(
          children: [
            ColorChipWidget(
              label: 'tertiary',
              color: colorScheme.tertiary,
              onColor: colorScheme.onTertiary,
            ),
            ColorChipWidget(
              label: 'onTertiary',
              color: colorScheme.onTertiary,
              onColor: colorScheme.tertiary,
            ),
            ColorChipWidget(
              label: 'tertiaryContainer',
              color: colorScheme.tertiaryContainer,
              onColor: colorScheme.onTertiaryContainer,
            ),
            ColorChipWidget(
              label: 'onTertiaryContainer',
              color: colorScheme.onTertiaryContainer,
              onColor: colorScheme.tertiaryContainer,
            ),
          ],
        ),
        const SizedBox(height: 10),
        ColorGroupWidget(
          children: [
            ColorChipWidget(
              label: 'tertiaryFixed',
              color: colorScheme.tertiaryFixed,
              onColor: colorScheme.onTertiaryFixed,
            ),
            ColorChipWidget(
              label: 'onTertiaryFixed',
              color: colorScheme.onTertiaryFixed,
              onColor: colorScheme.tertiaryFixed,
            ),
            ColorChipWidget(
              label: 'tertiaryFixedDim',
              color: colorScheme.tertiaryFixedDim,
              onColor: colorScheme.onTertiaryFixedVariant,
            ),
            ColorChipWidget(
              label: 'onTertiaryFixedVariant',
              color: colorScheme.onTertiaryFixedVariant,
              onColor: colorScheme.tertiaryFixedDim,
            ),
          ],
        ),
        const SizedBox(height: 10),
        ColorGroupWidget(
          children: [
            ColorChipWidget(
              label: 'error',
              color: colorScheme.error,
              onColor: colorScheme.onError,
            ),
            ColorChipWidget(
              label: 'onError',
              color: colorScheme.onError,
              onColor: colorScheme.error,
            ),
            ColorChipWidget(
              label: 'errorContainer',
              color: colorScheme.errorContainer,
              onColor: colorScheme.onErrorContainer,
            ),
            ColorChipWidget(
              label: 'onErrorContainer',
              color: colorScheme.onErrorContainer,
              onColor: colorScheme.errorContainer,
            ),
          ],
        ),
        const SizedBox(height: 10),
        ColorGroupWidget(
          children: [
            ColorChipWidget(
              label: 'surfaceDim',
              color: colorScheme.surfaceDim,
              onColor: colorScheme.onSurface,
            ),
            ColorChipWidget(
              label: 'surface',
              color: colorScheme.surface,
              onColor: colorScheme.onSurface,
            ),
            ColorChipWidget(
              label: 'surfaceBright',
              color: colorScheme.surfaceBright,
              onColor: colorScheme.onSurface,
            ),
            ColorChipWidget(
              label: 'surfaceContainerLowest',
              color: colorScheme.surfaceContainerLowest,
              onColor: colorScheme.onSurface,
            ),
            ColorChipWidget(
              label: 'surfaceContainerLow',
              color: colorScheme.surfaceContainerLow,
              onColor: colorScheme.onSurface,
            ),
            ColorChipWidget(
              label: 'surfaceContainer',
              color: colorScheme.surfaceContainer,
              onColor: colorScheme.onSurface,
            ),
            ColorChipWidget(
              label: 'surfaceContainerHigh',
              color: colorScheme.surfaceContainerHigh,
              onColor: colorScheme.onSurface,
            ),
            ColorChipWidget(
              label: 'surfaceContainerHighest',
              color: colorScheme.surfaceContainerHighest,
              onColor: colorScheme.onSurface,
            ),
            ColorChipWidget(
              label: 'onSurface',
              color: colorScheme.onSurface,
              onColor: colorScheme.surface,
            ),
            ColorChipWidget(
              label: 'onSurfaceVariant',
              color: colorScheme.onSurfaceVariant,
              onColor: colorScheme.surfaceContainerHighest,
            ),
          ],
        ),
        const SizedBox(height: 10),
        ColorGroupWidget(
          children: [
            ColorChipWidget(
              label: 'outline',
              color: colorScheme.outline,
              onColor: null,
            ),
            ColorChipWidget(
              label: 'shadow',
              color: colorScheme.shadow,
              onColor: null,
            ),
            ColorChipWidget(
              label: 'inverseSurface',
              color: colorScheme.inverseSurface,
              onColor: colorScheme.onInverseSurface,
            ),
            ColorChipWidget(
              label: 'onInverseSurface',
              color: colorScheme.onInverseSurface,
              onColor: colorScheme.inverseSurface,
            ),
            ColorChipWidget(
              label: 'inversePrimary',
              color: colorScheme.inversePrimary,
              onColor: colorScheme.primary,
            ),
          ],
        ),
      ],
    );
  }
}

class ColorChipWidget extends StatelessWidget {
  const ColorChipWidget({
    super.key,
    required this.color,
    this.onColor,
    required this.label,
  });

  final Color color;
  final Color? onColor;
  final String label;

  static Color contrastColor(Color color) =>
      switch (ThemeData.estimateBrightnessForColor(color)) {
        Brightness.light => Colors.black,
        Brightness.dark => Colors.white,
      };

  @override
  Widget build(BuildContext context) {
    final Color labelColor = onColor ?? contrastColor(color);

    return Container(
      color: color,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Expanded(
              child: Text(label, style: TextStyle(color: labelColor)),
            ),
          ],
        ),
      ),
    );
  }
}

class ColorGroupWidget extends StatelessWidget {
  const ColorGroupWidget({
    super.key,
    required this.children,
  });

  final List<ColorChipWidget> children;

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: Column(
          children: children,
        ),
      ),
    );
  }
}

class TextThemeColumnShowcase extends StatelessWidget {
  const TextThemeColumnShowcase({
    super.key,
    required this.textTheme,
    this.showDetails = false,
  });
  final TextTheme textTheme;
  final bool showDetails;

  @override
  Widget build(BuildContext context) {
    final String fontName = textTheme.bodyMedium!.fontFamily ?? '';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text('Font: $fontName', style: textTheme.titleSmall),
        _ShowTextStyle(
          'Display Large '
          '(${textTheme.displayLarge!.fontSize!.toStringAsFixed(0)})',
          style: textTheme.displayLarge!,
          infoStyle: textTheme.labelSmall!,
          showDetails: showDetails,
        ),
        _ShowTextStyle(
          'Display Medium '
          '(${textTheme.displayMedium!.fontSize!.toStringAsFixed(0)})',
          style: textTheme.displayMedium!,
          infoStyle: textTheme.labelSmall!,
          showDetails: showDetails,
        ),
        _ShowTextStyle(
          'Display Small '
          '(${textTheme.displaySmall!.fontSize!.toStringAsFixed(0)})',
          style: textTheme.displaySmall!,
          infoStyle: textTheme.labelSmall!,
          showDetails: showDetails,
        ),
        const SizedBox(height: 12),
        _ShowTextStyle(
          'Headline Large '
          '(${textTheme.headlineLarge!.fontSize!.toStringAsFixed(0)})',
          style: textTheme.headlineLarge!,
          infoStyle: textTheme.labelSmall!,
          showDetails: showDetails,
        ),
        _ShowTextStyle(
          'Headline Medium '
          '(${textTheme.headlineMedium!.fontSize!.toStringAsFixed(0)})',
          style: textTheme.headlineMedium!,
          infoStyle: textTheme.labelSmall!,
          showDetails: showDetails,
        ),
        _ShowTextStyle(
          'Headline Small '
          '(${textTheme.headlineSmall!.fontSize!.toStringAsFixed(0)})',
          style: textTheme.headlineSmall!,
          infoStyle: textTheme.labelSmall!,
          showDetails: showDetails,
        ),
        const SizedBox(height: 12),
        _ShowTextStyle(
          'Title Large '
          '(${textTheme.titleLarge!.fontSize!.toStringAsFixed(0)})',
          style: textTheme.titleLarge!,
          infoStyle: textTheme.labelSmall!,
          showDetails: showDetails,
        ),
        _ShowTextStyle(
          'Title Medium '
          '(${textTheme.titleMedium!.fontSize!.toStringAsFixed(0)})',
          style: textTheme.titleMedium!,
          infoStyle: textTheme.labelSmall!,
          showDetails: showDetails,
        ),
        _ShowTextStyle(
          'Title Small '
          '(${textTheme.titleSmall!.fontSize!.toStringAsFixed(0)})',
          style: textTheme.titleSmall!,
          infoStyle: textTheme.labelSmall!,
          showDetails: showDetails,
        ),
        const SizedBox(height: 12),
        _ShowTextStyle(
          'Body Large '
          '(${textTheme.bodyLarge!.fontSize!.toStringAsFixed(0)})',
          style: textTheme.bodyLarge!,
          infoStyle: textTheme.labelSmall!,
          showDetails: showDetails,
        ),
        _ShowTextStyle(
          'Body Medium '
          '(${textTheme.bodyMedium!.fontSize!.toStringAsFixed(0)})',
          style: textTheme.bodyMedium!,
          infoStyle: textTheme.labelSmall!,
          showDetails: showDetails,
        ),
        _ShowTextStyle(
          'Body Small '
          '(${textTheme.bodySmall!.fontSize!.toStringAsFixed(0)})',
          style: textTheme.bodySmall!,
          infoStyle: textTheme.labelSmall!,
          showDetails: showDetails,
        ),
        const SizedBox(height: 12),
        _ShowTextStyle(
          'Label Large '
          '(${textTheme.labelLarge!.fontSize!.toStringAsFixed(0)})',
          style: textTheme.labelLarge!,
          infoStyle: textTheme.labelSmall!,
          showDetails: showDetails,
        ),
        _ShowTextStyle(
          'Label Medium '
          '(${textTheme.labelMedium!.fontSize!.toStringAsFixed(0)})',
          style: textTheme.labelMedium!,
          infoStyle: textTheme.labelSmall!,
          showDetails: showDetails,
        ),
        _ShowTextStyle(
          'Label Small '
          '(${textTheme.labelSmall!.fontSize!.toStringAsFixed(0)})',
          style: textTheme.labelSmall!,
          infoStyle: textTheme.labelSmall!,
          showDetails: showDetails,
        ),
      ],
    );
  }
}

class _ShowTextStyle extends StatelessWidget {
  const _ShowTextStyle(
    this.label, {
    required this.style,
    required this.infoStyle,
    this.showDetails = false,
  });

  final String label;
  final TextStyle style;
  final TextStyle infoStyle;
  final bool showDetails;

  @override
  Widget build(BuildContext context) {
    final String font = style.fontFamily ?? '';
    final String size = style.fontSize!.toStringAsFixed(1);
    final String fontWeight = style.fontWeight!.toString();
    final String color = style.color!.toString();
    final String spacing = style.letterSpacing != null
        ? style.letterSpacing!.toStringAsFixed(2)
        : '';
    final String height = style.height != null
        ? ' height: ${style.height!.toStringAsFixed(2)}'
        : '';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(label, style: style),
        if (showDetails) ...<Widget>[
          const SizedBox(height: 4),
          Text(
            '$font $size pt, $fontWeight $color '
            'Letter spacing: $spacing$height',
            style: infoStyle,
          ),
          const SizedBox(height: 4),
        ],
      ],
    );
  }
}

class _TextScaleShowcase extends ConsumerWidget {
  const _TextScaleShowcase();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final double textScalerFactory = ref.watch(
      themeSettingsProvider.select(
        (settings) => settings.textScaleFactor,
      ),
    );
    return Slider(
      value: textScalerFactory,
      divisions: 10,
      label: textScalerFactory.toStringAsFixed(1),
      onChanged: (value) {
        ref.read(Settings.textScaleFactorProvider.notifier).set(value);
      },
      min: 0.8,
      max: 1.8,
    );
  }
}
