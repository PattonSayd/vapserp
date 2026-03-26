import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/core/services/persistence/key_value_db.dart';
import 'package:vaps_erp/core/services/persistence/key_value_db_prefs.dart';

final bool _debug = !kReleaseMode && true;

class SettingsEntry<T> extends Notifier<T> {
  SettingsEntry({
    required this.key,
    required this.defaultValue,
  });

  /// The default value for the settings entry.
  final T defaultValue;

  /// The key used to store the value in the key-value DB.
  final String key;

  @override
  T build() {
    state = defaultValue;

    ref.onDispose(() {
      if (_debug) {
        debugPrint('SettingsEntry disposed');
      }
    });

    init();
    return state;
  }

  void init() {
    final KeyValueDb db = ref.read(keyValueDbProvider);
    final T newValue = db.get(key, defaultValue);
    if (state != newValue) state = newValue;
  }

  void set(T newValue) {
    if (state == newValue) return;
    state = newValue;
    final KeyValueDb db = ref.read(keyValueDbProvider);
    unawaited(db.put(key, value: newValue));
  }

  void reset() {
    if (state == defaultValue) return;
    state = defaultValue;
    final KeyValueDb db = ref.read(keyValueDbProvider);
    unawaited(db.put(key, value: defaultValue));
  }
}

// TODO: cизменить если использовать генератор
// @riverpod
// class SettingsEntry<T> extends _$SettingsEntry<T> {
//   late final String key;
//   late final T defaultValue;

//   @override
//   T build({
//     required String key,
//     required T defaultValue,
//   }) {
//     this.key = key;
//     this.defaultValue = defaultValue;

//     state = defaultValue;

//     ref.onDispose(() {
//       debugPrint('SettingsEntry<$T> disposed ($key)');
//     });

//     _init();
//     return state;
//   }

//   void _init() {
//     final KeyValueDb db = ref.read(keyValueDbProvider);
//     final T newValue = db.get(key, defaultValue);
//     if (state != newValue) state = newValue;
//   }

//   void set(T newValue) {
//     if (state == newValue) return;
//     state = newValue;
//     final KeyValueDb db = ref.read(keyValueDbProvider);
//     unawaited(db.put(key, value: newValue));
//   }

//   void reset() {
//     if (state == defaultValue) return;
//     state = defaultValue;
//     final KeyValueDb db = ref.read(keyValueDbProvider);
//     unawaited(db.put(key, value: defaultValue));
//   }
// }
// final useMaterial3Provider = settingsEntryProvider<bool>(
//   key: _keyUseMaterial3,
//   defaultValue: _useMaterial3,
// );
