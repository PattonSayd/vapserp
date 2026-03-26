// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'purchase_offer_form_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(PurchaseOfferFormController)
const purchaseOfferFormControllerProvider =
    PurchaseOfferFormControllerProvider._();

final class PurchaseOfferFormControllerProvider
    extends
        $NotifierProvider<PurchaseOfferFormController, PurchaseOfferFormState> {
  const PurchaseOfferFormControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'purchaseOfferFormControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$purchaseOfferFormControllerHash();

  @$internal
  @override
  PurchaseOfferFormController create() => PurchaseOfferFormController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PurchaseOfferFormState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PurchaseOfferFormState>(value),
    );
  }
}

String _$purchaseOfferFormControllerHash() =>
    r'd8a5b482a6bdc110f94a58eeea7e98378161a8c8';

abstract class _$PurchaseOfferFormController
    extends $Notifier<PurchaseOfferFormState> {
  PurchaseOfferFormState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref as $Ref<PurchaseOfferFormState, PurchaseOfferFormState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<PurchaseOfferFormState, PurchaseOfferFormState>,
              PurchaseOfferFormState,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
