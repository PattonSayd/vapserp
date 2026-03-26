// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_transfer_slip_form_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ProductTransferSlipFormController)
const productTransferSlipFormControllerProvider =
    ProductTransferSlipFormControllerProvider._();

final class ProductTransferSlipFormControllerProvider
    extends
        $NotifierProvider<
          ProductTransferSlipFormController,
          ProductTransferSlipFormState
        > {
  const ProductTransferSlipFormControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'productTransferSlipFormControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() =>
      _$productTransferSlipFormControllerHash();

  @$internal
  @override
  ProductTransferSlipFormController create() =>
      ProductTransferSlipFormController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ProductTransferSlipFormState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ProductTransferSlipFormState>(value),
    );
  }
}

String _$productTransferSlipFormControllerHash() =>
    r'4f212172e75fadfc5b9a766a6ee78df2fbc77381';

abstract class _$ProductTransferSlipFormController
    extends $Notifier<ProductTransferSlipFormState> {
  ProductTransferSlipFormState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref
            as $Ref<ProductTransferSlipFormState, ProductTransferSlipFormState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                ProductTransferSlipFormState,
                ProductTransferSlipFormState
              >,
              ProductTransferSlipFormState,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
