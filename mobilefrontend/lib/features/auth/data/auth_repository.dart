import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/features/auth/data/services/auth_local_service.dart';
import 'package:vaps_erp/features/auth/data/services/auth_service.dart';
import 'package:vaps_erp/features/auth/data/dtos/sign_in_with_email_request.dart';
import 'package:vaps_erp/features/auth/domain/user.dart';

final authRepositoryProvider = Provider.autoDispose<AuthRepository>((ref) {
  return AuthRepository(
    service: ref.watch(authServiceProvider),
    localService: ref.watch(authLocalServiceProvider),
  );
}, name: 'AuthRepositoryProvider');

class AuthRepository {
  const AuthRepository({
    required this.service,
    required this.localService,
  });

  final AuthService service;
  final AuthLocalService localService;

  Future<User> signInWithEmail(
    SignInWithEmailRequest request, {
    CancelToken? cancelToken,
  }) async {
    final response = await service.signInWithEmail(request);
    await localService.cacheUserData(response);
    return response.toEntity;
  }

  Future<User?> getUserData() async {
    final user = await localService.getUserData();
    return user?.toEntity;
  }

  Future<void> signOut() async {
    await localService.clearUserData();
  }
}
