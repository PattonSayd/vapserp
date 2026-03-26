// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'remote_settings_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(RemoteSettingsNotifier)
const remoteSettingsProvider = RemoteSettingsNotifierProvider._();

final class RemoteSettingsNotifierProvider
    extends $AsyncNotifierProvider<RemoteSettingsNotifier, RemoteSettingsBo> {
  const RemoteSettingsNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'remoteSettingsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$remoteSettingsNotifierHash();

  @$internal
  @override
  RemoteSettingsNotifier create() => RemoteSettingsNotifier();
}

String _$remoteSettingsNotifierHash() =>
    r'2c457fb4d64b16bd73acc79cb5b5eac7d181f049';

abstract class _$RemoteSettingsNotifier
    extends $AsyncNotifier<RemoteSettingsBo> {
  FutureOr<RemoteSettingsBo> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref as $Ref<AsyncValue<RemoteSettingsBo>, RemoteSettingsBo>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<RemoteSettingsBo>, RemoteSettingsBo>,
              AsyncValue<RemoteSettingsBo>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
