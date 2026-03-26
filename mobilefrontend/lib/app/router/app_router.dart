import 'package:auto_route/auto_route.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import 'package:vaps_erp/app/router/app_router.gr.dart';
import 'package:vaps_erp/app/router/guards/auth_guard.dart';
import 'package:vaps_erp/app/router/routes/purcashing_managment_routes.dart';
import 'package:vaps_erp/app/router/routes/sales_managment_routes.dart';
import 'package:vaps_erp/app/router/routes/stock_managment_routes.dart';
import 'package:vaps_erp/core/utils/logger/router_log_observer.dart';

// make false to disable debug features
final _debug = !kReleaseMode && true;

final appRouterProvider = Provider<AppRouter>((ref) {
  return AppRouter(ref);
}, name: 'appRouterProvider');

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  AppRouter(this.ref);
  final Ref ref;

  /// Initializes the router configuration.
  RouterConfig<Object>? routerConfig() {
    return config(
      navigatorObservers: () => [
        /// TODO
        /// При использовании auto_route, анимация hero не работает.
        /// Временное решениe - добавить `HeroController()`
        HeroController(),
        SentryNavigatorObserver(),
        if (_debug) RouterLogObserver(appRouter: this),
      ],
    );
  }

  @override
  RouteType get defaultRouteType => const RouteType.adaptive();

  @override
  List<AutoRoute> get routes => [
    /// Authentication routes
    ///
    AutoRoute(
      page: SignInRoute.page,
      path: '/sign-in',
      // initial: true,
    ),
    AutoRoute(page: SignUpRoute.page, path: '/sign-up'),
    AutoRoute(page: EmailEntryRoute.page, path: '/email-entry'),
    AutoRoute(page: VerifyEmailCodeRoute.page, path: '/verify-email-code'),
    AutoRoute(page: SetNewPasswordRoute.page, path: '/set-new-password'),
    AutoRoute(page: ParametersRoute.page, path: '/parameters'),
    AutoRoute(page: AppearanceRoute.page, path: '/theme-showcase'),

    /// Main application routes
    ///
    AutoRoute(
      page: MainTabsRoute.page,
      path: '/main-tabs',
      initial: true,
      guards: [AuthGuard(ref)],
      children: [
        AutoRoute(page: ModulesRoute.page, path: 'modules', initial: true),
        AutoRoute(page: DashboardRoute.page, path: 'dashboard'),
        AutoRoute(page: ProfileRoute.page, path: 'profile'),
      ],
    ),
    AutoRoute(page: SubmodulesRoute.page, path: '/sub-modules'),

    /// Stock management routes
    ///
    ...stockDefinitionRoutes(),
    ...stockDocumentRoutes(),

    /// Sales management routes
    ///
    ...salesDocumentRoutes(),

    /// Purchasing management routes
    ///
    ...purchaseReturnDocumentRoutes(),

    /// TODO temp
    ///
    AutoRoute(
      page: RespCenterRoute.page,
      path: '/resp-center',
    ),
  ];
}
