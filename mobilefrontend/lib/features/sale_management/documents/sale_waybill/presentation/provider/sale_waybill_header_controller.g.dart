// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sale_waybill_header_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(SaleWaybillHeaderController)
const saleWaybillHeaderControllerProvider =
    SaleWaybillHeaderControllerProvider._();

final class SaleWaybillHeaderControllerProvider
    extends
        $NotifierProvider<SaleWaybillHeaderController, SaleWaybillHeaderState> {
  const SaleWaybillHeaderControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'saleWaybillHeaderControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$saleWaybillHeaderControllerHash();

  @$internal
  @override
  SaleWaybillHeaderController create() => SaleWaybillHeaderController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SaleWaybillHeaderState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SaleWaybillHeaderState>(value),
    );
  }
}

String _$saleWaybillHeaderControllerHash() =>
    r'b6e6bfe2a8016b67435b567d79ce022596c3f042';

abstract class _$SaleWaybillHeaderController
    extends $Notifier<SaleWaybillHeaderState> {
  SaleWaybillHeaderState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref as $Ref<SaleWaybillHeaderState, SaleWaybillHeaderState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<SaleWaybillHeaderState, SaleWaybillHeaderState>,
              SaleWaybillHeaderState,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
