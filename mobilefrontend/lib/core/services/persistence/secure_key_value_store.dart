import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:vaps_erp/core/error_handling/internal_exception_type.dart';

final _debug = !kReleaseMode && true;

final secureKeyValueStoreProvider = Provider<SecureKeyValueStore>((ref) {
  return const SecureKeyValueStore();
}, name: 'SecureKeyValueStore');

class SecureKeyValueStore {
  const SecureKeyValueStore() : _secureStorage = const FlutterSecureStorage();
  final FlutterSecureStorage _secureStorage;

  Future<String?> get(String key) => _futureErrorHandler(
    () async {
      final value = await _secureStorage.read(key: key);
      if (_debug) {
        debugPrint(
          'Secure get: ["$key"] = $value (${value.runtimeType})',
        );
      }

      return value;
    },
  );

  Future<void> put({required String key, required String value}) =>
      _futureErrorHandler(
        () async {
          final result = await _secureStorage.write(key: key, value: value);
          if (_debug) {
            debugPrint(
              'Secure put: ["$key"] = $value (${value.runtimeType})',
            );
          }
          return result;
        },
      );

  Future<void> delete(String key) => _futureErrorHandler(
    () => _secureStorage.delete(key: key),
  );

  Future<Map<String, String>> getAll() => _futureErrorHandler(
    () => _secureStorage.readAll(),
  );

  Future<void> clear() => _futureErrorHandler(
    () => _secureStorage.deleteAll(),
  );

  Future<T> _futureErrorHandler<T>(Future<T> Function() body) async {
    try {
      return await body.call();
    } catch (e, st) {
      final error = e.handleInternalException;
      throw Error.throwWithStackTrace(error, st);
    }
  }
}
