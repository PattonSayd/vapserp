// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sale_offer_header_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(SaleOfferHeaderController)
const saleOfferHeaderControllerProvider = SaleOfferHeaderControllerProvider._();

final class SaleOfferHeaderControllerProvider
    extends $NotifierProvider<SaleOfferHeaderController, SaleOfferHeaderState> {
  const SaleOfferHeaderControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'saleOfferHeaderControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$saleOfferHeaderControllerHash();

  @$internal
  @override
  SaleOfferHeaderController create() => SaleOfferHeaderController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SaleOfferHeaderState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SaleOfferHeaderState>(value),
    );
  }
}

String _$saleOfferHeaderControllerHash() =>
    r'49f13081b0dd899885003832c4eda31198111241';

abstract class _$SaleOfferHeaderController
    extends $Notifier<SaleOfferHeaderState> {
  SaleOfferHeaderState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<SaleOfferHeaderState, SaleOfferHeaderState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<SaleOfferHeaderState, SaleOfferHeaderState>,
              SaleOfferHeaderState,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
