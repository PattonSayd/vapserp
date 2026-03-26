import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/app/initialization/composition/scope_container.dart';
import 'package:vaps_erp/app/router/app_router.dart';

import 'package:vaps_erp/core/localization/localization_extension.dart';
import 'package:vaps_erp/app/app_scope.dart';
import 'package:vaps_erp/core/theme/data/themes.dart';
import 'package:vaps_erp/core/theme/domain/theme_settings.dart';
import 'package:vaps_erp/development/dev_showcase_screen.dart';
import 'package:vaps_erp/features/settings/data/settings.dart';
import 'package:vaps_erp/features/appearance/presentation/providers/theme_settings_provider.dart';
import 'package:vaps_erp/generated/l10n.dart';

/// make false to disable debug features
final bool _debug = !kReleaseMode && true;

class App extends ConsumerStatefulWidget {
  const App({super.key});

  @override
  ConsumerState<App> createState() => _AppState();
}

class _AppState extends ConsumerState<App> {
  late final AppRouter _appRouter;
  late final ScopeContainer scope = AppScope.of(context);

  @override
  void initState() {
    _appRouter = ref.read(appRouterProvider);
    super.initState();
  }

  @override
  void dispose() {
    _appRouter.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final String locale = ref.watch(Settings.localeProvider);

    // Reading the theme settings from the provider
    final ThemeSettings themeSettings = ref.watch(themeSettingsProvider);

    return MaterialApp.router(
      title: scope.config.appTitle,
      theme: Themes.use(Brightness.light, themeSettings),
      darkTheme: Themes.use(Brightness.dark, themeSettings),
      themeMode: themeSettings.themeMode,
      localizationsDelegates: S.delegate.localizationsDelegates,
      supportedLocales: S.delegate.supportedLocales,
      localeResolutionCallback: S.delegate.localeResolution,
      locale: Locale(locale),
      routerConfig: _appRouter.routerConfig(),
      builder: _builder,
    );
  }

  Widget _builder(BuildContext context, Widget? child) {
    final ApplyTextScale builder = ApplyTextScale(
      child: child!,
    );

    if (_debug) {
      return Navigator(
        pages: [
          MaterialPage(
            key: const ValueKey('DevShowcasePage'),
            child: Overlay(
              initialEntries: [
                OverlayEntry(builder: (context) => builder),
                OverlayEntry(
                  builder: (context) => const DevDraggableButtonOverlay(),
                ),
              ],
            ),
          ),
        ],
        onDidRemovePage: (page) => true,
      );
    }

    return builder;
  }
}

class ApplyTextScale extends ConsumerWidget {
  const ApplyTextScale({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final double textScaleFactor = ref.watch(
      themeSettingsProvider.select((settings) => settings.textScaleFactor),
    );

    return MediaQuery(
      data: MediaQuery.of(context).copyWith(
        textScaler: TextScaler.linear(textScaleFactor),
      ),
      child: child,
    );
  }
}
