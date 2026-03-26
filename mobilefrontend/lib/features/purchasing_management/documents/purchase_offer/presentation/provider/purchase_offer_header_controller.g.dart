// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'purchase_offer_header_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(PurchaseOfferHeaderController)
const purchaseOfferHeaderControllerProvider =
    PurchaseOfferHeaderControllerProvider._();

final class PurchaseOfferHeaderControllerProvider
    extends
        $NotifierProvider<
          PurchaseOfferHeaderController,
          PurchaseOfferHeaderState
        > {
  const PurchaseOfferHeaderControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'purchaseOfferHeaderControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$purchaseOfferHeaderControllerHash();

  @$internal
  @override
  PurchaseOfferHeaderController create() => PurchaseOfferHeaderController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PurchaseOfferHeaderState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PurchaseOfferHeaderState>(value),
    );
  }
}

String _$purchaseOfferHeaderControllerHash() =>
    r'70b7ee07f3f9db2bae92dccab1b8ccbdb52e2674';

abstract class _$PurchaseOfferHeaderController
    extends $Notifier<PurchaseOfferHeaderState> {
  PurchaseOfferHeaderState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref as $Ref<PurchaseOfferHeaderState, PurchaseOfferHeaderState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<PurchaseOfferHeaderState, PurchaseOfferHeaderState>,
              PurchaseOfferHeaderState,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
