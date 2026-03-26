// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'purchase_waybill_header_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(PurchaseWaybillHeaderController)
const purchaseWaybillHeaderControllerProvider =
    PurchaseWaybillHeaderControllerProvider._();

final class PurchaseWaybillHeaderControllerProvider
    extends
        $NotifierProvider<
          PurchaseWaybillHeaderController,
          PurchaseWaybillHeaderState
        > {
  const PurchaseWaybillHeaderControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'purchaseWaybillHeaderControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$purchaseWaybillHeaderControllerHash();

  @$internal
  @override
  PurchaseWaybillHeaderController create() => PurchaseWaybillHeaderController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PurchaseWaybillHeaderState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PurchaseWaybillHeaderState>(value),
    );
  }
}

String _$purchaseWaybillHeaderControllerHash() =>
    r'0db7352e5014143e3384f845e7942f1cbc4b6898';

abstract class _$PurchaseWaybillHeaderController
    extends $Notifier<PurchaseWaybillHeaderState> {
  PurchaseWaybillHeaderState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref
            as $Ref<PurchaseWaybillHeaderState, PurchaseWaybillHeaderState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                PurchaseWaybillHeaderState,
                PurchaseWaybillHeaderState
              >,
              PurchaseWaybillHeaderState,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
