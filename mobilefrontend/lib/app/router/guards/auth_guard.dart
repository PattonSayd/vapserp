import 'package:auto_route/auto_route.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/app/router/app_router.gr.dart';
import 'package:vaps_erp/features/auth/presentation/providers/auth_state_provider.dart';

class AuthGuard extends AutoRouteGuard {
  const AuthGuard(this.ref);

  final Ref ref;

  @override
  void onNavigation(NavigationResolver resolver, StackRouter router) async {
    final user = ref.read(currentUserStateProvider).value?.user;
    if (user != null) {
      resolver.next(true);
    } else {
      resolver.redirectUntil(
        const SignInRoute(),
      );
    }
  }
}
