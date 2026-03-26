import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_library/ui_library.dart';
import 'package:vaps_erp/app/router/app_router.gr.dart';
import 'package:vaps_erp/core/extensions/widget_ref_extension.dart';
import 'package:vaps_erp/features/auth/presentation/providers/sign_out_provider.dart';
import 'package:vaps_erp/features/shared/vaps_icon_logo.dart';
import 'package:vaps_erp/features/main/models/main_tab_data.dart';

@RoutePage()
class MainTabsScreen extends ConsumerStatefulWidget {
  const MainTabsScreen({super.key});

  @override
  ConsumerState<MainTabsScreen> createState() => _MainTabsScreenState();
}

class _MainTabsScreenState extends ConsumerState<MainTabsScreen> {
  @override
  Widget build(BuildContext context) {
    ref.easyListen(
      signOutControllerProvider,
      whenData: (data) {
        context.replaceRoute(const SignInRoute());
      },
    );

    final scheme = Theme.of(context).colorScheme;
    return AutoTabsRouter.tabBar(
      routes: MainTabData.routes,
      physics: const NeverScrollableScrollPhysics(),
      builder: (context, child, _) {
        final tabsRouter = AutoTabsRouter.of(context);
        return PopScope(
          child: WindowsClassLayout(
            compact: (context) => _compactLayout(
              child,
              scheme: scheme,
              activeIndex: tabsRouter.activeIndex,
              setActiveIndex: tabsRouter.setActiveIndex,
            ),
            medium: (context) => _mediumOrLargeLayout(
              child,
              scheme: scheme,
              activeIndex: tabsRouter.activeIndex,
              setActiveIndex: tabsRouter.setActiveIndex,
            ),
          ),
        );
      },
    );
  }

  Scaffold _compactLayout(
    Widget child, {
    required ColorScheme scheme,
    required int activeIndex,
    required ValueChanged<int> setActiveIndex,
  }) {
    return Scaffold(
      body: child,
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(
              color: Theme.of(context).colorScheme.outlineVariant,
            ),
          ),
        ),
        child: NavigationBar(
          maintainBottomViewPadding: false,
          selectedIndex: activeIndex,
          onDestinationSelected: setActiveIndex,
          destinations: MainTabData.values.map((tab) {
            return NavigationDestination(
              selectedIcon: Icon(tab.selectedIcon),
              icon: Icon(tab.icon),
              label: tab.label(context),
            );
          }).toList(),
        ),
      ),
    );
  }

  Scaffold _mediumOrLargeLayout(
    Widget child, {
    required ColorScheme scheme,
    required int activeIndex,
    required ValueChanged<int> setActiveIndex,
  }) {
    return Scaffold(
      body: Row(
        children: [
          NavigationRail(
            scrollable: true,
            selectedIndex: activeIndex,
            onDestinationSelected: setActiveIndex,
            destinations: MainTabData.values.map((tab) {
              return NavigationRailDestination(
                padding: const EdgeInsets.symmetric(vertical: 12),
                selectedIcon: Icon(tab.selectedIcon),
                icon: Icon(tab.icon),
                label: Text(tab.label(context)),
              );
            }).toList(),
          ),
          const VerticalDivider(thickness: 0.6, width: 1),
          Expanded(
            child: child,
          ),
        ],
      ),
    );
  }
}
