import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/features/settings/data/remote_settigs_service.dart';
import 'package:vaps_erp/features/settings/domain/remote_settins.dart';

final remoteSettingsRepositoryProvider =
    Provider.autoDispose<RemoteSettingsRepository>(
      (ref) =>
          RemoteSettingsRepository(ref.watch(remoteSettingsServiceProvider)),
      name: 'remoteSettingsRepositoryProvider',
    );

class RemoteSettingsRepository {
  final RemoteSettingsService _service;
  const RemoteSettingsRepository(this._service);

  Future<RemoteSettingsBo> getSettings() async {
    final response = await _service.getSettings();
    await _service.cacheSettings(response);
    return response.toEntity;
  }

  Future<RemoteSettingsBo?> getCacheSettings() async {
    final dto = await _service.getCacheSettings();
    return dto?.toEntity;
  }

  Future<void> clear() async {
    await _service.clear();
  }
}
