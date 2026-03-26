import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/features/auth/presentation/providers/auth_state_provider.dart';

class TokenInterceptor extends QueuedInterceptor {
  TokenInterceptor(this.ref);
  final ProviderContainer ref;
  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = ref.read(currentUserStateProvider).value?.user?.token;
    options.headers['Authorization'] = 'Bearer $token';
    handler.next(options);
  }

  @override
  void onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final int? statusCode = err.response?.statusCode;
    if (statusCode == HttpStatus.forbidden ||
        statusCode == HttpStatus.unauthorized) {
      ref.read(currentUserStateProvider.notifier).unAuthenticateUser();
    }

    handler.next(err);
  }
}
