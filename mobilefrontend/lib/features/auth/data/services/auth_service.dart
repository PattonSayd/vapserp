import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/core/services/api/helper_models/handle_rest_response.dart';
import 'package:vaps_erp/core/services/api/rest_client.dart';
import 'package:vaps_erp/core/utils/type_cast.dart';
import 'package:vaps_erp/features/auth/data/dtos/auth_dto.dart';
import 'package:vaps_erp/features/auth/data/dtos/sign_in_with_email_request.dart';

final authServiceProvider = Provider.autoDispose<AuthService>((ref) {
  return AuthService(ref.watch(restClientProvider));
}, name: 'AuthServiceProvider');

class AuthService {
  final RestClient _client;
  const AuthService(this._client);

  static const String path = '/api/auth';

  Future<UserDto> signInWithEmail(
    SignInWithEmailRequest request, {
    CancelToken? cancelToken,
  }) async {
    final RestResponse response = await _client.post<APIMap>(
      '$path/login',
      data: request.toJson(),
      cancelToken: cancelToken,
    );

    return handleRestResponse(
      response,
      (Object? json) => UserDto.fromJson(json as APIMap),
    );
  }
}
