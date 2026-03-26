// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_transfer_slip_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ProductTransferSlipListNotifier)
const productTransferSlipListProvider =
    ProductTransferSlipListNotifierFamily._();

final class ProductTransferSlipListNotifierProvider
    extends
        $AsyncNotifierProvider<
          ProductTransferSlipListNotifier,
          PaginatedData<ProductTransferSlipListItemVm>
        > {
  const ProductTransferSlipListNotifierProvider._({
    required ProductTransferSlipListNotifierFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'productTransferSlipListProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$productTransferSlipListNotifierHash();

  @override
  String toString() {
    return r'productTransferSlipListProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  ProductTransferSlipListNotifier create() => ProductTransferSlipListNotifier();

  @override
  bool operator ==(Object other) {
    return other is ProductTransferSlipListNotifierProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$productTransferSlipListNotifierHash() =>
    r'24b3c552ff1519de8df0b80a6aa1d1db037cb6f9';

final class ProductTransferSlipListNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          ProductTransferSlipListNotifier,
          AsyncValue<PaginatedData<ProductTransferSlipListItemVm>>,
          PaginatedData<ProductTransferSlipListItemVm>,
          FutureOr<PaginatedData<ProductTransferSlipListItemVm>>,
          String
        > {
  const ProductTransferSlipListNotifierFamily._()
    : super(
        retry: null,
        name: r'productTransferSlipListProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ProductTransferSlipListNotifierProvider call(String query) =>
      ProductTransferSlipListNotifierProvider._(argument: query, from: this);

  @override
  String toString() => r'productTransferSlipListProvider';
}

abstract class _$ProductTransferSlipListNotifier
    extends $AsyncNotifier<PaginatedData<ProductTransferSlipListItemVm>> {
  late final _$args = ref.$arg as String;
  String get query => _$args;

  FutureOr<PaginatedData<ProductTransferSlipListItemVm>> build(String query);
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build(_$args);
    final ref =
        this.ref
            as $Ref<
              AsyncValue<PaginatedData<ProductTransferSlipListItemVm>>,
              PaginatedData<ProductTransferSlipListItemVm>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<PaginatedData<ProductTransferSlipListItemVm>>,
                PaginatedData<ProductTransferSlipListItemVm>
              >,
              AsyncValue<PaginatedData<ProductTransferSlipListItemVm>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(ProductTransferSlipByIdNotifier)
const productTransferSlipByIdProvider =
    ProductTransferSlipByIdNotifierProvider._();

final class ProductTransferSlipByIdNotifierProvider
    extends
        $AsyncNotifierProvider<
          ProductTransferSlipByIdNotifier,
          ProductTransferSlipHeaderDetailsVm?
        > {
  const ProductTransferSlipByIdNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'productTransferSlipByIdProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$productTransferSlipByIdNotifierHash();

  @$internal
  @override
  ProductTransferSlipByIdNotifier create() => ProductTransferSlipByIdNotifier();
}

String _$productTransferSlipByIdNotifierHash() =>
    r'957e4b4b9819fe9ae5e53db8c07bc8cfbfdd7b1f';

abstract class _$ProductTransferSlipByIdNotifier
    extends $AsyncNotifier<ProductTransferSlipHeaderDetailsVm?> {
  FutureOr<ProductTransferSlipHeaderDetailsVm?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref
            as $Ref<
              AsyncValue<ProductTransferSlipHeaderDetailsVm?>,
              ProductTransferSlipHeaderDetailsVm?
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<ProductTransferSlipHeaderDetailsVm?>,
                ProductTransferSlipHeaderDetailsVm?
              >,
              AsyncValue<ProductTransferSlipHeaderDetailsVm?>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(ProductTransferSlipMutationNotifier)
const productTransferSlipMutationProvider =
    ProductTransferSlipMutationNotifierProvider._();

final class ProductTransferSlipMutationNotifierProvider
    extends $AsyncNotifierProvider<ProductTransferSlipMutationNotifier, void> {
  const ProductTransferSlipMutationNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'productTransferSlipMutationProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() =>
      _$productTransferSlipMutationNotifierHash();

  @$internal
  @override
  ProductTransferSlipMutationNotifier create() =>
      ProductTransferSlipMutationNotifier();
}

String _$productTransferSlipMutationNotifierHash() =>
    r'1b1e9732545ef9231cecba03991a0fe4a379be5e';

abstract class _$ProductTransferSlipMutationNotifier
    extends $AsyncNotifier<void> {
  FutureOr<void> build();
  @$mustCallSuper
  @override
  void runBuild() {
    build();
    final ref = this.ref as $Ref<AsyncValue<void>, void>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<void>, void>,
              AsyncValue<void>,
              Object?,
              Object?
            >;
    element.handleValue(ref, null);
  }
}
