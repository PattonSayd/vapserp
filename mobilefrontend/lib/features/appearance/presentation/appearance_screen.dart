import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:ui_library/ui_library.dart';
import 'package:vaps_erp/app/router/app_router.gr.dart';
import 'package:vaps_erp/features/shared/sliver_bar_imply.dart';
import 'package:vaps_erp/core/theme/domain/used_theme.dart';
import 'package:vaps_erp/features/settings/data/settings.dart';
import 'package:vaps_erp/features/appearance/presentation/providers/theme_settings_provider.dart';
import 'package:vaps_erp/generated/l10n.dart';

@RoutePage()
class AppearanceScreen extends StatelessWidget {
  const AppearanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.surfaceBright,

      body: const SafeArea(
        child: Center(
          child: WindowsConstrainedLayout(
            child: _ContentLayout(),
          ),
        ),
      ),
    );
  }
}

class _ContentLayout extends ConsumerWidget {
  const _ContentLayout();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final l10n = S.of(context);
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          scrolledUnderElevation: 0,
          backgroundColor: theme.colorScheme.surfaceBright,
          pinned: true,
          toolbarHeight: kToolbarHeight,
          expandedHeight: 110,
          actions: [
            const _ResetButton(),
            const SizedBox(width: 8),
          ],
          flexibleSpace: FlexibleSpaceBar(
            expandedTitleScale: 1.25,
            centerTitle: true,
            title: Text(
              l10n.appAppearance,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                height: 1.2,
              ),
              overflow: TextOverflow.fade,
              softWrap: false,
              textScaler: TextScaler.noScaling,
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 24),
                _Title(l10n.chooseThemeMode),
                const SizedBox(height: 30),
                const _ThemeModeShowcase(),
                const SizedBox(height: 32),
                _Title(l10n.organizationColor),
                const SizedBox(height: 26),
                const _UsedThemeShowCase(),
                const SizedBox(height: 26),
                _Title(l10n.textSize),
                const SizedBox(height: 26),
                const _TextScaleShowcase(),
                const SizedBox(height: 26),
              ],
            ),
          ),
        ),
        SliverFillRemaining(
          hasScrollBody: false,
          child: Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: FilledButton(
                onPressed: () {
                  context.router.pushAndPopUntil(
                    const MainTabsRoute(),
                    predicate: (route) => false,
                  );
                },
                child: Text(l10n.next),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _Title extends StatelessWidget {
  const _Title(this.title);

  final String title;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Text(
      title,
      style: theme.textTheme.bodyLarge?.copyWith(
        color: theme.colorScheme.onSurfaceVariant,
      ),
    );
  }
}

class _ThemeModeShowcase extends ConsumerWidget {
  const _ThemeModeShowcase();

  void onChangedThemeMode(WidgetRef ref, ThemeMode mode) {
    ref.read(Settings.themeModeProvider.notifier).set(mode.index);
  }

  String _localizedModeName(BuildContext context, ThemeMode mode) {
    final l10n = S.of(context);
    return switch (mode) {
      ThemeMode.light => l10n.light,
      ThemeMode.dark => l10n.dark,
      ThemeMode.system => l10n.system,
    };
  }

  void onChangedScheme(WidgetRef ref, UsedTheme theme) {
    ref.read(Settings.usedThemeProvider.notifier).set(theme.index);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final brightness = MediaQuery.platformBrightnessOf(context);
    final themeSettings = ref.watch(themeSettingsProvider);
    final usedTheme = themeSettings.usedTheme;
    final currentMode = themeSettings.themeMode;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: ThemeMode.values.map((mode) {
        final isSelected = currentMode == mode;
        final scheme = usedTheme.byThemeMode(mode, brightness);
        return GestureDetector(
          onTap: () => onChangedThemeMode(ref, mode),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: 70,
                child: AspectRatio(
                  aspectRatio: 0.52,
                  child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      color: scheme.inversePrimary,
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        if (isSelected)
                          BoxShadow(
                            color: scheme.primary.withValues(alpha: .9),
                            blurRadius: 10,
                            offset: const Offset(0, 2),
                          ),
                      ],
                    ),
                    child: ThemeSimulator(
                      colorScheme: scheme,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(_localizedModeName(context, mode)),
            ],
          ),
        );
      }).toList(),
    );
  }
}

class _ResetButton extends ConsumerWidget {
  const _ResetButton();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    return TextButton(
      onPressed: () {
        Settings.reset(ref);
      },
      child: Text(
        S.of(context).reset,
        style: theme.textTheme.bodyLarge?.copyWith(
          color: theme.colorScheme.primary,
        ),
      ),
    );
  }
}

class _UsedThemeShowCase extends ConsumerWidget {
  const _UsedThemeShowCase();

  void onChangedScheme(WidgetRef ref, UsedTheme theme) {
    ref.read(Settings.usedThemeProvider.notifier).set(theme.index);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final brightness = Theme.brightnessOf(context);
    final themeSettings = ref.read(themeSettingsProvider);
    final usedTheme = themeSettings.usedTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Center(
        child: Wrap(
          spacing: 20,
          runSpacing: 20,
          children: UsedTheme.values.map((theme) {
            final scheme = theme.byBrightness(brightness);
            final isSelected = usedTheme == theme;
            return GestureDetector(
              onTap: () => onChangedScheme(ref, theme),
              child: Container(
                width: 44,
                height: 44,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: isSelected
                      ? Border.all(color: scheme.primary, width: 2)
                      : null,
                ),
                child: Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: scheme.primaryContainer,
                    border: Border.all(
                      color: scheme.primary,
                      width: 4,
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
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
      divisions: 3,
      label: textScalerFactory.toStringAsFixed(1),
      onChanged: (value) {
        ref.read(Settings.textScaleFactorProvider.notifier).set(value);
      },
      min: 0.9,
      max: 1.2,
    );
  }
}
