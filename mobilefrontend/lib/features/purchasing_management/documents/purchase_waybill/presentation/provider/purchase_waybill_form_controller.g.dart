// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'purchase_waybill_form_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(PurchaseWaybillFormController)
const purchaseWaybillFormControllerProvider =
    PurchaseWaybillFormControllerProvider._();

final class PurchaseWaybillFormControllerProvider
    extends
        $NotifierProvider<
          PurchaseWaybillFormController,
          PurchaseWaybillFormState
        > {
  const PurchaseWaybillFormControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'purchaseWaybillFormControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$purchaseWaybillFormControllerHash();

  @$internal
  @override
  PurchaseWaybillFormController create() => PurchaseWaybillFormController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PurchaseWaybillFormState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PurchaseWaybillFormState>(value),
    );
  }
}

String _$purchaseWaybillFormControllerHash() =>
    r'c1a7a2dd501466f681469b499a6374111b90fb1c';

abstract class _$PurchaseWaybillFormController
    extends $Notifier<PurchaseWaybillFormState> {
  PurchaseWaybillFormState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref as $Ref<PurchaseWaybillFormState, PurchaseWaybillFormState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<PurchaseWaybillFormState, PurchaseWaybillFormState>,
              PurchaseWaybillFormState,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
