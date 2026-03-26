import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/core/services/api/helper_models/handle_rest_response.dart';
import 'package:vaps_erp/core/services/api/rest_client.dart';
import 'package:vaps_erp/core/services/persistence/key_value_db.dart';
import 'package:vaps_erp/core/services/persistence/key_value_db_prefs.dart';
import 'package:vaps_erp/core/utils/type_cast.dart';
import 'package:vaps_erp/features/settings/data/remote_settings_dto.dart';

final remoteSettingsServiceProvider =
    Provider.autoDispose<RemoteSettingsService>(
      (ref) => RemoteSettingsService(
        ref.read(restClientProvider),
        ref.read(keyValueDbProvider),
      ),
      name: 'remoteSettingsServiceProvider',
    );

class RemoteSettingsService {
  final RestClient _client;
  final KeyValueDb _prefs;

  const RemoteSettingsService(this._client, this._prefs);
  static const String path = '/api/app-settings';

  static const String _remoteSettings = 'remote_settings_cache';

  Future<RemoteSettingsDto> getSettings({CancelToken? cancelToken}) async {
    final RestResponse response = await _client.get<APIMap>(
      path,
      cancelToken: cancelToken,
    );

    return handleRestResponse(response, (Object? json) {
      return RemoteSettingsDto.fromJson(json as APIMap);
    });
  }

  Future<void> cacheSettings(RemoteSettingsDto settings) async {
    final jsonString = json.encode(settings.toJson());
    await _prefs.put(
      _remoteSettings,
      value: jsonString,
    );
  }

  Future<RemoteSettingsDto?> getCacheSettings() async {
    final jsonString = _prefs.get<String?>(_remoteSettings, null);
    if (jsonString == null) return null;

    return RemoteSettingsDto.fromJson(json.decode(jsonString));
  }

  Future<void> clear() async {
    await _prefs.remove(_remoteSettings);
  }
}
