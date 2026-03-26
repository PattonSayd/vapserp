// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'purchase_return_waybill_form_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(PurchaseReturnWaybillFormController)
const purchaseReturnWaybillFormControllerProvider =
    PurchaseReturnWaybillFormControllerProvider._();

final class PurchaseReturnWaybillFormControllerProvider
    extends
        $NotifierProvider<
          PurchaseReturnWaybillFormController,
          PurchaseReturnWaybillFormState
        > {
  const PurchaseReturnWaybillFormControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'purchaseReturnWaybillFormControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() =>
      _$purchaseReturnWaybillFormControllerHash();

  @$internal
  @override
  PurchaseReturnWaybillFormController create() =>
      PurchaseReturnWaybillFormController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PurchaseReturnWaybillFormState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PurchaseReturnWaybillFormState>(
        value,
      ),
    );
  }
}

String _$purchaseReturnWaybillFormControllerHash() =>
    r'039ab42e6d7a05a79fe059ba2e16cf0135568dd9';

abstract class _$PurchaseReturnWaybillFormController
    extends $Notifier<PurchaseReturnWaybillFormState> {
  PurchaseReturnWaybillFormState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref
            as $Ref<
              PurchaseReturnWaybillFormState,
              PurchaseReturnWaybillFormState
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                PurchaseReturnWaybillFormState,
                PurchaseReturnWaybillFormState
              >,
              PurchaseReturnWaybillFormState,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
