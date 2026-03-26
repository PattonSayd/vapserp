// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_warehouse_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(getWarehouses)
const getWarehousesProvider = GetWarehousesFamily._();

final class GetWarehousesProvider
    extends
        $FunctionalProvider<
          AsyncValue<PaginatedData<Warehouse>>,
          PaginatedData<Warehouse>,
          FutureOr<PaginatedData<Warehouse>>
        >
    with
        $FutureModifier<PaginatedData<Warehouse>>,
        $FutureProvider<PaginatedData<Warehouse>> {
  const GetWarehousesProvider._({
    required GetWarehousesFamily super.from,
    required (QueryPageArgs, {WarehouseType? filterByType}) super.argument,
  }) : super(
         retry: null,
         name: r'getWarehousesProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$getWarehousesHash();

  @override
  String toString() {
    return r'getWarehousesProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $FutureProviderElement<PaginatedData<Warehouse>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<PaginatedData<Warehouse>> create(Ref ref) {
    final argument =
        this.argument as (QueryPageArgs, {WarehouseType? filterByType});
    return getWarehouses(ref, argument.$1, filterByType: argument.filterByType);
  }

  @override
  bool operator ==(Object other) {
    return other is GetWarehousesProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$getWarehousesHash() => r'd20fd257b11291688bcb0d66c4c128e58f764606';

final class GetWarehousesFamily extends $Family
    with
        $FunctionalFamilyOverride<
          FutureOr<PaginatedData<Warehouse>>,
          (QueryPageArgs, {WarehouseType? filterByType})
        > {
  const GetWarehousesFamily._()
    : super(
        retry: null,
        name: r'getWarehousesProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  GetWarehousesProvider call(
    QueryPageArgs args, {
    WarehouseType? filterByType,
  }) => GetWarehousesProvider._(
    argument: (args, filterByType: filterByType),
    from: this,
  );

  @override
  String toString() => r'getWarehousesProvider';
}
