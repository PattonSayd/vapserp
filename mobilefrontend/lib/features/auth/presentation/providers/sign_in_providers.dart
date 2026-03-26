import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaps_erp/features/auth/data/auth_repository.dart';
import 'package:vaps_erp/features/auth/data/dtos/sign_in_with_email_request.dart';
import 'package:vaps_erp/features/auth/presentation/providers/auth_state_provider.dart';

part 'sign_in_providers.g.dart';

@riverpod
class SignInController extends _$SignInController {
  @override
  FutureOr<void> build() {}

  Future<void> signIn(SignInWithEmailRequest request) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final authRepo = ref.read(authRepositoryProvider);
      final user = await authRepo.signInWithEmail(request);
      ref.read(currentUserStateProvider.notifier).authenticateUser(user);
    });
  }
}
