import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:vaps_erp/app/router/app_router.dart';
import 'package:vaps_erp/core/utils/logger/logger.dart';

final _logger = devlog(tag: 'routing');

class RouterLogObserver extends AutoRouterObserver {
  final AppRouter appRouter;

  RouterLogObserver({
    required this.appRouter,
  });

  @override
  void didPush(Route route, Route? previousRoute) {
    _logger.info(
      'Pushed: ${route.settings.name}, Prev: ${previousRoute?.settings.name}, Stack${_stack()}',
    );
  }

  @override
  void didPop(Route route, Route? previousRoute) {
    _logger.info(
      'Poped: ${route.settings.name}, Active: ${previousRoute?.settings.name}, Stack${_stack()}',
    );
  }

  @override
  void didRemove(Route route, Route? previousRoute) {
    _logger.info(
      'Removed: ${route.settings.name}, Prev: ${previousRoute?.settings.name}, Stack${_stack()}',
    );
  }

  @override
  void didReplace({Route? newRoute, Route? oldRoute}) {
    _logger.info(
      'Replaced to: ${newRoute?.settings.name}, From: ${oldRoute?.settings.name}, Stack${_stack()}',
    );
  }

  @override
  void didInitTabRoute(TabPageRoute route, TabPageRoute? previousRoute) {
    _logger.info(
      'Tab visited: ${route.name}, Prev: ${previousRoute?.name}, Stack${_stack()}',
    );
  }

  @override
  void didChangeTabRoute(TabPageRoute route, TabPageRoute previousRoute) {
    _logger.info(
      'Tab re-visited: ${route.name}, Prev: ${previousRoute.name}, Stack${_stack()}',
    );
  }

  String _stack() => appRouter.stack.map((e) => e.name).toString();
}

// TODO использовать при необходимости
// class UnfocusNavigatorObserver extends NavigatorObserver {
//   @override
//   void didPush(Route route, Route? previousRoute) {
//     FocusManager.instance.primaryFocus?.unfocus();
//     super.didPush(route, previousRoute);
//   }
// }
