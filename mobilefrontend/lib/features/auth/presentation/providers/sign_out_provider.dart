import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaps_erp/features/auth/data/auth_repository.dart';
import 'package:vaps_erp/features/auth/presentation/providers/auth_state_provider.dart';
import 'package:vaps_erp/features/settings/data/remote_settings_repository.dart';

part 'sign_out_provider.g.dart';

@riverpod
class SignOutController extends _$SignOutController {
  @override
  FutureOr<void> build() {
    ref.listen(currentUserStateProvider, (_, next) {
      next.whenData((cb) async {
        if (cb == null) {
          await signOut();
        }
      });
    });
  }

  Future<void> signOut() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      unawaited(ref.read(authRepositoryProvider).signOut());
      unawaited(ref.read(remoteSettingsRepositoryProvider).clear());
    });
  }
}
