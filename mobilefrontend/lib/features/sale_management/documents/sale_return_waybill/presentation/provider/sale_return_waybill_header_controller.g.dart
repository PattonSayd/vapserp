// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sale_return_waybill_header_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(SaleReturnWaybillHeaderController)
const saleReturnWaybillHeaderControllerProvider =
    SaleReturnWaybillHeaderControllerProvider._();

final class SaleReturnWaybillHeaderControllerProvider
    extends
        $NotifierProvider<
          SaleReturnWaybillHeaderController,
          SaleReturnWaybillHeaderState
        > {
  const SaleReturnWaybillHeaderControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'saleReturnWaybillHeaderControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() =>
      _$saleReturnWaybillHeaderControllerHash();

  @$internal
  @override
  SaleReturnWaybillHeaderController create() =>
      SaleReturnWaybillHeaderController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SaleReturnWaybillHeaderState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SaleReturnWaybillHeaderState>(value),
    );
  }
}

String _$saleReturnWaybillHeaderControllerHash() =>
    r'cb34f94f67618c13f1fae91d56f09fee5570e6a0';

abstract class _$SaleReturnWaybillHeaderController
    extends $Notifier<SaleReturnWaybillHeaderState> {
  SaleReturnWaybillHeaderState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref
            as $Ref<SaleReturnWaybillHeaderState, SaleReturnWaybillHeaderState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                SaleReturnWaybillHeaderState,
                SaleReturnWaybillHeaderState
              >,
              SaleReturnWaybillHeaderState,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
