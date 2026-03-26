// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_transfer_slip_header_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ProductTransferSlipHeaderController)
const productTransferSlipHeaderControllerProvider =
    ProductTransferSlipHeaderControllerProvider._();

final class ProductTransferSlipHeaderControllerProvider
    extends
        $NotifierProvider<
          ProductTransferSlipHeaderController,
          ProductTransferSlipHeaderState
        > {
  const ProductTransferSlipHeaderControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'productTransferSlipHeaderControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() =>
      _$productTransferSlipHeaderControllerHash();

  @$internal
  @override
  ProductTransferSlipHeaderController create() =>
      ProductTransferSlipHeaderController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ProductTransferSlipHeaderState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ProductTransferSlipHeaderState>(
        value,
      ),
    );
  }
}

String _$productTransferSlipHeaderControllerHash() =>
    r'b32b4e632b45d6347958e6a7b33c15419c69789e';

abstract class _$ProductTransferSlipHeaderController
    extends $Notifier<ProductTransferSlipHeaderState> {
  ProductTransferSlipHeaderState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref
            as $Ref<
              ProductTransferSlipHeaderState,
              ProductTransferSlipHeaderState
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                ProductTransferSlipHeaderState,
                ProductTransferSlipHeaderState
              >,
              ProductTransferSlipHeaderState,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
