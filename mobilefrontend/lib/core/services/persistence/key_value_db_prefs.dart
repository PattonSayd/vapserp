import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vaps_erp/core/error_handling/internal_exception_type.dart';
import 'package:vaps_erp/core/services/persistence/key_value_db.dart';
import 'package:vaps_erp/core/utils/functional/same_types.dart';

final _debug = !kReleaseMode && false;

// @Riverpod(keepAlive: true)
// KeyValueDb keyValueDb(Ref ref) => KeyValueDbPrefs();

final keyValueDbProvider = Provider<KeyValueDb>((ref) {
  return KeyValueDbPrefs();
}, name: 'KeyValueDbPrefs');

class KeyValueDbPrefs implements KeyValueDb {
  late final SharedPreferences _prefs;

  @override
  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
    if (_debug) {
      debugPrint('SharedPreferences initialized');
    }
  }

  @override
  Future<bool> put<T>(String key, {required T value}) async {
    return _futureErrorHandler(() async {
      if (sameTypes<T, bool?>()) {
        if (value == null) {
          final result = await _prefs.setBool(key, false);
          if (_debug) {
            debugPrint(
              'Prefs put: ["$key"] = $value (${value.runtimeType})',
            );
          }
          return result;
        } else {
          final result = await _prefs.setBool(key, value as bool);
          if (_debug) {
            debugPrint(
              'Prefs put: ["$key"] = $value (${value.runtimeType})',
            );
          }
          return result;
        }
      }
      if (sameTypes<T, bool>()) {
        final result = await _prefs.setBool(key, value as bool);
        if (_debug) {
          debugPrint(
            'Prefs put: ["$key"] = $value (${value.runtimeType})',
          );
        }

        return result;
      }
      if (sameTypes<T, int?>()) {
        if (value == null) {
          final result = await _prefs.setInt(key, -1);
          if (_debug) {
            debugPrint(
              'Prefs put: ["$key"] = $value (${value.runtimeType})',
            );
          }
          return result;
        } else {
          final result = await _prefs.setInt(key, value as int);
          if (_debug) {
            debugPrint(
              'Prefs put: ["$key"] = $value (${value.runtimeType})',
            );
          }
          return result;
        }
      }
      if (sameTypes<T, int>()) {
        final result = await _prefs.setInt(key, value as int);
        if (_debug) {
          debugPrint(
            'Prefs put: ["$key"] = $value (${value.runtimeType})',
          );
        }
        return result;
      }
      if (sameTypes<T, double?>()) {
        if (value == null) {
          final result = await _prefs.setDouble(key, -1.0);
          if (_debug) {
            debugPrint(
              'Prefs put: ["$key"] = $value (${value.runtimeType})',
            );
          }
          return result;
        } else {
          final result = await _prefs.setDouble(key, value as double);
          if (_debug) {
            debugPrint(
              'Prefs put: ["$key"] = $value (${value.runtimeType})',
            );
          }
          return result;
        }
      }
      if (sameTypes<T, double>()) {
        final result = await _prefs.setDouble(key, value as double);
        if (_debug) {
          debugPrint(
            'Prefs put: ["$key"] = $value (${value.runtimeType})',
          );
        }
        return result;
      }
      if (sameTypes<T, String?>()) {
        if (value == null) {
          final result = await _prefs.setString(key, '<NULL>');
          if (_debug) {
            debugPrint(
              'Prefs put: ["$key"] = $value (${value.runtimeType})',
            );
          }
          return result;
        } else {
          final result = await _prefs.setString(key, value as String);
          if (_debug) {
            debugPrint(
              'Prefs put: ["$key"] = $value (${value.runtimeType})',
            );
          }
          return result;
        }
      }
      if (sameTypes<T, String>()) {
        final result = await _prefs.setString(key, value as String);
        if (_debug) {
          debugPrint(
            'Prefs put: ["$key"] = $value (${value.runtimeType})',
          );
        }
        return result;
      }
      if (_debug) {
        debugPrint(
          'Error prefs put: type $T is not supported for key "$key" with value "$value".',
        );
      }
      return false;
    });
  }

  @override
  T get<T>(String key, T defaultValue) {
    return _errorHandler(() {
      if (sameTypes<T, bool?>()) {
        final bool? value = _prefs.getBool(key);
        if (_debug) {
          debugPrint(
            'Prefs get: ["$key"] = $value (${value.runtimeType}?)',
          );
        }
        if (value == null) return defaultValue;
        return value as T;
      }
      if (sameTypes<T, bool>()) {
        final bool value = _prefs.getBool(key) ?? defaultValue as bool;
        if (_debug) {
          debugPrint(
            'Prefs get: ["$key"] = $value (${value.runtimeType})',
          );
        }
        return value as T;
      }
      if (sameTypes<T, int?>()) {
        final int? value = _prefs.getInt(key);
        if (_debug) {
          debugPrint(
            'Prefs get: ["$key"] = $value (${value.runtimeType}?)',
          );
        }
        if (value == null) return defaultValue;
        if (value < 0) return null as T;
        return value as T;
      }
      if (sameTypes<T, int>()) {
        final int value = _prefs.getInt(key) ?? defaultValue as int;
        if (_debug) {
          debugPrint(
            'Prefs get: ["$key"] = $value (${value.runtimeType})',
          );
        }
        return value as T;
      }
      if (sameTypes<T, double?>()) {
        final double? value = _prefs.getDouble(key) ?? defaultValue as double?;
        if (_debug) {
          debugPrint(
            'Prefs get: ["$key"] = $value (${value.runtimeType}?)',
          );
        }
        if (value == null) return defaultValue;
        if (value < 0.0) return null as T;
        return value as T;
      }
      if (sameTypes<T, double>()) {
        final double value = _prefs.getDouble(key) ?? defaultValue as double;

        if (_debug) {
          debugPrint(
            'Prefs get: ["$key"] = $value (${value.runtimeType})',
          );
        }
        return value as T;
      }
      if (sameTypes<T, String?>()) {
        final String? value = _prefs.getString(key) ?? defaultValue as String?;
        if (_debug) {
          debugPrint(
            'Prefs get: ["$key"] = $value (${value.runtimeType}?)',
          );
        }
        if (value == null) return defaultValue;
        if (value == '<NULL>') return null as T;
        return value as T;
      }
      if (sameTypes<T, String>()) {
        final String value = _prefs.getString(key) ?? defaultValue as String;
        if (_debug) {
          debugPrint(
            'Prefs get: ["$key"] = $value (${value.runtimeType})',
          );
        }
        return value as T;
      }
      return defaultValue;
    });
  }

  @override
  Future<bool> clear() async {
    return _futureErrorHandler(() async {
      final res = await _prefs.clear();

      debugPrint(
        'Prefs clear   : $res (${res.runtimeType}?)',
      );

      return res;
    });
  }

  @override
  Future<bool> remove(String key) async {
    return _futureErrorHandler(() async {
      return _prefs.remove(key);
    });
  }

  T _errorHandler<T>(T Function() body) {
    try {
      return body.call();
    } catch (e, st) {
      final error = e.handleInternalException;
      throw Error.throwWithStackTrace(error, st);
    }
  }

  Future<T> _futureErrorHandler<T>(Future<T> Function() body) async {
    try {
      return await body.call();
    } catch (e, st) {
      final error = e.handleInternalException;
      throw Error.throwWithStackTrace(error, st);
    }
  }
}
