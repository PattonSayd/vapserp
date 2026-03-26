import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:vaps_erp/app/router/app_router.gr.dart';
import 'package:auto_route/auto_route.dart';

enum MainTabData {
  modules(
    route: ModulesRoute(),
    icon: FluentIcons.apps_28_regular,
    selectedIcon: FluentIcons.apps_28_filled,
  ),
  dashboard(
    route: DashboardRoute(),
    icon: FluentIcons.align_bottom_28_regular,
    selectedIcon: FluentIcons.align_bottom_28_filled,
  ),
  profile(
    route: ProfileRoute(),
    icon: FluentIcons.person_28_regular,
    selectedIcon: FluentIcons.person_available_20_regular,
  );

  final PageRouteInfo route;
  final IconData icon;
  final IconData selectedIcon;

  const MainTabData({
    required this.route,
    required this.icon,
    required this.selectedIcon,
  });

  String label(BuildContext context) {
    return switch (this) {
      MainTabData.modules => 'Modules',
      MainTabData.profile => 'Profile',
      MainTabData.dashboard => 'Dashboard',
    };
  }

  static List<PageRouteInfo> get routes => values.map((e) => e.route).toList();
}
