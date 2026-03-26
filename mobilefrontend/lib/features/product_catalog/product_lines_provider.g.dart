// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_lines_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ProductLinesController)
const productLinesControllerProvider = ProductLinesControllerProvider._();

final class ProductLinesControllerProvider
    extends
        $NotifierProvider<
          ProductLinesController,
          Map<String, ProductFormStateBase>
        > {
  const ProductLinesControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'productLinesControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$productLinesControllerHash();

  @$internal
  @override
  ProductLinesController create() => ProductLinesController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Map<String, ProductFormStateBase> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Map<String, ProductFormStateBase>>(
        value,
      ),
    );
  }
}

String _$productLinesControllerHash() =>
    r'27deefc84c6d9be63590a63704bc2e90afc9bc03';

abstract class _$ProductLinesController
    extends $Notifier<Map<String, ProductFormStateBase>> {
  Map<String, ProductFormStateBase> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref
            as $Ref<
              Map<String, ProductFormStateBase>,
              Map<String, ProductFormStateBase>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                Map<String, ProductFormStateBase>,
                Map<String, ProductFormStateBase>
              >,
              Map<String, ProductFormStateBase>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
