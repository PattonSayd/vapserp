// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fixed_asset_base_form_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(FixedAssetBaseFormController)
const fixedAssetBaseFormControllerProvider =
    FixedAssetBaseFormControllerProvider._();

final class FixedAssetBaseFormControllerProvider
    extends
        $NotifierProvider<
          FixedAssetBaseFormController,
          FixedAssetBaseFormState
        > {
  const FixedAssetBaseFormControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'fixedAssetBaseFormControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$fixedAssetBaseFormControllerHash();

  @$internal
  @override
  FixedAssetBaseFormController create() => FixedAssetBaseFormController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FixedAssetBaseFormState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FixedAssetBaseFormState>(value),
    );
  }
}

String _$fixedAssetBaseFormControllerHash() =>
    r'5647fafd19baec6e6c07c594e46a4dc752ee7108';

abstract class _$FixedAssetBaseFormController
    extends $Notifier<FixedAssetBaseFormState> {
  FixedAssetBaseFormState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref as $Ref<FixedAssetBaseFormState, FixedAssetBaseFormState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<FixedAssetBaseFormState, FixedAssetBaseFormState>,
              FixedAssetBaseFormState,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
