// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fixed_asset_form_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(FixedAssetFormController)
const fixedAssetFormControllerProvider = FixedAssetFormControllerProvider._();

final class FixedAssetFormControllerProvider
    extends $NotifierProvider<FixedAssetFormController, FixedAssetFormState> {
  const FixedAssetFormControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'fixedAssetFormControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$fixedAssetFormControllerHash();

  @$internal
  @override
  FixedAssetFormController create() => FixedAssetFormController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FixedAssetFormState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FixedAssetFormState>(value),
    );
  }
}

String _$fixedAssetFormControllerHash() =>
    r'5f0d92076195f5b5ac6c6edd69fdbcbd9fee48cf';

abstract class _$FixedAssetFormController
    extends $Notifier<FixedAssetFormState> {
  FixedAssetFormState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<FixedAssetFormState, FixedAssetFormState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<FixedAssetFormState, FixedAssetFormState>,
              FixedAssetFormState,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
