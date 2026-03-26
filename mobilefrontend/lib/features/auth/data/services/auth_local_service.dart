import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/core/services/persistence/secure_key_value_store.dart';
import 'package:vaps_erp/features/auth/data/dtos/auth_dto.dart';

final authLocalServiceProvider = Provider.autoDispose<AuthLocalService>((ref) {
  return AuthLocalService(ref.read(secureKeyValueStoreProvider));
}, name: 'AuthLocalServiceProvider');

class AuthLocalService {
  const AuthLocalService(this._secureStorage);

  final SecureKeyValueStore _secureStorage;

  static const String userSessionKey = 'user_session_key';

  Future<void> cacheUserData(UserDto userDto) async {
    final jsonString = json.encode(userDto.toJson());
    await _secureStorage.put(
      key: userSessionKey,
      value: jsonString,
    );
  }

  Future<UserDto?> getUserData() async {
    final jsonString = await _secureStorage.get(userSessionKey);
    if (jsonString == null) return null;

    final userDto = UserDto.fromJson(
      json.decode(jsonString) as Map<String, dynamic>,
    );
    return userDto;
  }

  Future<void> clearUserData() async {
    await _secureStorage.clear();
  }
}

// class KeyValueDbSecure {
//   const KeyValueDbSecure({required this.secureStorage});

//   final FlutterSecureStorage secureStorage;

//   Future<String?> getSession() => _futureErrorHandler(
//     () => secureStorage.read(key: _Keys.session),
//   );

//   Future<void> setSession(String value) => _futureErrorHandler(
//     () => secureStorage.write(key: _Keys.session, value: value),
//   );

//   Future<void> unSetSession() =>
//       _futureErrorHandler(() => secureStorage.delete(key: _Keys.session));

//   Future<T> _futureErrorHandler<T>(Future<T> Function() body) async {
//     try {
//       return await body.call();
//     } catch (e, st) {
//       final error = e.handleInternalException;
//       throw Error.throwWithStackTrace(error, st);
//     }
//   }
// }
