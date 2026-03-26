import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaps_erp/features/settings/data/remote_settings_repository.dart';
import 'package:vaps_erp/features/settings/domain/remote_settins.dart';
part 'remote_settings_provider.g.dart';

@riverpod
class RemoteSettingsNotifier extends _$RemoteSettingsNotifier {
  @override
  FutureOr<RemoteSettingsBo> build() async => _loadData();

  FutureOr<RemoteSettingsBo> _loadData() async {
    final repo = ref.watch(remoteSettingsRepositoryProvider);
    final settings = await repo.getSettings();
    return settings;
  }
}
