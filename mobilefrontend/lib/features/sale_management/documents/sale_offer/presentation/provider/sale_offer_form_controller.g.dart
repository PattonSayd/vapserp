// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sale_offer_form_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(SaleOfferFormController)
const saleOfferFormControllerProvider = SaleOfferFormControllerProvider._();

final class SaleOfferFormControllerProvider
    extends $NotifierProvider<SaleOfferFormController, SaleOfferFormState> {
  const SaleOfferFormControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'saleOfferFormControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$saleOfferFormControllerHash();

  @$internal
  @override
  SaleOfferFormController create() => SaleOfferFormController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SaleOfferFormState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SaleOfferFormState>(value),
    );
  }
}

String _$saleOfferFormControllerHash() =>
    r'e259ebbaca880757b04d17528309aeac54548299';

abstract class _$SaleOfferFormController extends $Notifier<SaleOfferFormState> {
  SaleOfferFormState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<SaleOfferFormState, SaleOfferFormState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<SaleOfferFormState, SaleOfferFormState>,
              SaleOfferFormState,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
