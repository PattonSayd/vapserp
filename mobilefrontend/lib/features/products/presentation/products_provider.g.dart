// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'products_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ProductDefinitionController)
@Deprecated('remove it later')
const productDefinitionControllerProvider =
    ProductDefinitionControllerProvider._();

@Deprecated('remove it later')
final class ProductDefinitionControllerProvider
    extends $AsyncNotifierProvider<ProductDefinitionController, void> {
  const ProductDefinitionControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'productDefinitionControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$productDefinitionControllerHash();

  @$internal
  @override
  ProductDefinitionController create() => ProductDefinitionController();
}

String _$productDefinitionControllerHash() =>
    r'3bd4fd6b64075d3bc9bc32533782fc3a09318f71';

@Deprecated('remove it later')
abstract class _$ProductDefinitionController extends $AsyncNotifier<void> {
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

@ProviderFor(ProductShortNotifier)
const productShortProvider = ProductShortNotifierFamily._();

final class ProductShortNotifierProvider
    extends
        $AsyncNotifierProvider<
          ProductShortNotifier,
          PaginatedData<ProductShort>
        > {
  const ProductShortNotifierProvider._({
    required ProductShortNotifierFamily super.from,
    required (String, {ProductGroupFilters? filter}) super.argument,
  }) : super(
         retry: null,
         name: r'productShortProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$productShortNotifierHash();

  @override
  String toString() {
    return r'productShortProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  ProductShortNotifier create() => ProductShortNotifier();

  @override
  bool operator ==(Object other) {
    return other is ProductShortNotifierProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$productShortNotifierHash() =>
    r'ebc3df1c95b048a9b07c9b7e23ecc19a79b242ec';

final class ProductShortNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          ProductShortNotifier,
          AsyncValue<PaginatedData<ProductShort>>,
          PaginatedData<ProductShort>,
          FutureOr<PaginatedData<ProductShort>>,
          (String, {ProductGroupFilters? filter})
        > {
  const ProductShortNotifierFamily._()
    : super(
        retry: null,
        name: r'productShortProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ProductShortNotifierProvider call(
    String query, {
    ProductGroupFilters? filter,
  }) => ProductShortNotifierProvider._(
    argument: (query, filter: filter),
    from: this,
  );

  @override
  String toString() => r'productShortProvider';
}

abstract class _$ProductShortNotifier
    extends $AsyncNotifier<PaginatedData<ProductShort>> {
  late final _$args = ref.$arg as (String, {ProductGroupFilters? filter});
  String get query => _$args.$1;
  ProductGroupFilters? get filter => _$args.filter;

  FutureOr<PaginatedData<ProductShort>> build(
    String query, {
    ProductGroupFilters? filter,
  });
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build(_$args.$1, filter: _$args.filter);
    final ref =
        this.ref
            as $Ref<
              AsyncValue<PaginatedData<ProductShort>>,
              PaginatedData<ProductShort>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<PaginatedData<ProductShort>>,
                PaginatedData<ProductShort>
              >,
              AsyncValue<PaginatedData<ProductShort>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(ProductsNotifier)
const productsProvider = ProductsNotifierFamily._();

final class ProductsNotifierProvider
    extends $AsyncNotifierProvider<ProductsNotifier, PaginatedData<Product>> {
  const ProductsNotifierProvider._({
    required ProductsNotifierFamily super.from,
    required (String, {ProductGroupFilters? filter, ProductQueryParams? params})
    super.argument,
  }) : super(
         retry: null,
         name: r'productsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$productsNotifierHash();

  @override
  String toString() {
    return r'productsProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  ProductsNotifier create() => ProductsNotifier();

  @override
  bool operator ==(Object other) {
    return other is ProductsNotifierProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$productsNotifierHash() => r'67e0f157f8a2e5ba7ca9e6f4983b2a6a66aba194';

final class ProductsNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          ProductsNotifier,
          AsyncValue<PaginatedData<Product>>,
          PaginatedData<Product>,
          FutureOr<PaginatedData<Product>>,
          (String, {ProductGroupFilters? filter, ProductQueryParams? params})
        > {
  const ProductsNotifierFamily._()
    : super(
        retry: null,
        name: r'productsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ProductsNotifierProvider call(
    String query, {
    ProductGroupFilters? filter,
    ProductQueryParams? params,
  }) => ProductsNotifierProvider._(
    argument: (query, filter: filter, params: params),
    from: this,
  );

  @override
  String toString() => r'productsProvider';
}

abstract class _$ProductsNotifier
    extends $AsyncNotifier<PaginatedData<Product>> {
  late final _$args =
      ref.$arg
          as (
            String, {
            ProductGroupFilters? filter,
            ProductQueryParams? params,
          });
  String get query => _$args.$1;
  ProductGroupFilters? get filter => _$args.filter;
  ProductQueryParams? get params => _$args.params;

  FutureOr<PaginatedData<Product>> build(
    String query, {
    ProductGroupFilters? filter,
    ProductQueryParams? params,
  });
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build(
      _$args.$1,
      filter: _$args.filter,
      params: _$args.params,
    );
    final ref =
        this.ref
            as $Ref<AsyncValue<PaginatedData<Product>>, PaginatedData<Product>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<PaginatedData<Product>>,
                PaginatedData<Product>
              >,
              AsyncValue<PaginatedData<Product>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(ProductByIdNotifier)
const productByIdProvider = ProductByIdNotifierProvider._();

final class ProductByIdNotifierProvider
    extends $AsyncNotifierProvider<ProductByIdNotifier, Product?> {
  const ProductByIdNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'productByIdProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$productByIdNotifierHash();

  @$internal
  @override
  ProductByIdNotifier create() => ProductByIdNotifier();
}

String _$productByIdNotifierHash() =>
    r'7e1dfd9bcd75867a0b8e7bc3068c73def02a5a40';

abstract class _$ProductByIdNotifier extends $AsyncNotifier<Product?> {
  FutureOr<Product?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<AsyncValue<Product?>, Product?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<Product?>, Product?>,
              AsyncValue<Product?>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
