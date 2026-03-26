// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'purchase_return_waybill_header_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(PurchaseReturnWaybillHeaderController)
const purchaseReturnWaybillHeaderControllerProvider =
    PurchaseReturnWaybillHeaderControllerProvider._();

final class PurchaseReturnWaybillHeaderControllerProvider
    extends
        $NotifierProvider<
          PurchaseReturnWaybillHeaderController,
          PurchaseReturnWaybillHeaderState
        > {
  const PurchaseReturnWaybillHeaderControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'purchaseReturnWaybillHeaderControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() =>
      _$purchaseReturnWaybillHeaderControllerHash();

  @$internal
  @override
  PurchaseReturnWaybillHeaderController create() =>
      PurchaseReturnWaybillHeaderController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PurchaseReturnWaybillHeaderState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PurchaseReturnWaybillHeaderState>(
        value,
      ),
    );
  }
}

String _$purchaseReturnWaybillHeaderControllerHash() =>
    r'6ec4bd4d886a749111a856bd7d9161f0e40251a8';

abstract class _$PurchaseReturnWaybillHeaderController
    extends $Notifier<PurchaseReturnWaybillHeaderState> {
  PurchaseReturnWaybillHeaderState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref
            as $Ref<
              PurchaseReturnWaybillHeaderState,
              PurchaseReturnWaybillHeaderState
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                PurchaseReturnWaybillHeaderState,
                PurchaseReturnWaybillHeaderState
              >,
              PurchaseReturnWaybillHeaderState,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
