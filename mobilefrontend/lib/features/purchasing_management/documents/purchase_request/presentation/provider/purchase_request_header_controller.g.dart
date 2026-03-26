// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'purchase_request_header_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(PurchaseRequestHeaderController)
const purchaseRequestHeaderControllerProvider =
    PurchaseRequestHeaderControllerProvider._();

final class PurchaseRequestHeaderControllerProvider
    extends
        $NotifierProvider<
          PurchaseRequestHeaderController,
          PurchaseRequestHeaderState
        > {
  const PurchaseRequestHeaderControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'purchaseRequestHeaderControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$purchaseRequestHeaderControllerHash();

  @$internal
  @override
  PurchaseRequestHeaderController create() => PurchaseRequestHeaderController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PurchaseRequestHeaderState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PurchaseRequestHeaderState>(value),
    );
  }
}

String _$purchaseRequestHeaderControllerHash() =>
    r'71c6955bf258c73738bb4fe09edae79fcd0e36b7';

abstract class _$PurchaseRequestHeaderController
    extends $Notifier<PurchaseRequestHeaderState> {
  PurchaseRequestHeaderState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref
            as $Ref<PurchaseRequestHeaderState, PurchaseRequestHeaderState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                PurchaseRequestHeaderState,
                PurchaseRequestHeaderState
              >,
              PurchaseRequestHeaderState,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
