// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'warehouse_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(WarehouseNotifier)
const warehouseProvider = WarehouseNotifierFamily._();

final class WarehouseNotifierProvider
    extends
        $AsyncNotifierProvider<WarehouseNotifier, PaginatedData<Warehouse>> {
  const WarehouseNotifierProvider._({
    required WarehouseNotifierFamily super.from,
    required (String, {WarehouseType? byType}) super.argument,
  }) : super(
         retry: null,
         name: r'warehouseProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$warehouseNotifierHash();

  @override
  String toString() {
    return r'warehouseProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  WarehouseNotifier create() => WarehouseNotifier();

  @override
  bool operator ==(Object other) {
    return other is WarehouseNotifierProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$warehouseNotifierHash() => r'315011998268e0f336940772250f3f63a567a82c';

final class WarehouseNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          WarehouseNotifier,
          AsyncValue<PaginatedData<Warehouse>>,
          PaginatedData<Warehouse>,
          FutureOr<PaginatedData<Warehouse>>,
          (String, {WarehouseType? byType})
        > {
  const WarehouseNotifierFamily._()
    : super(
        retry: null,
        name: r'warehouseProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  WarehouseNotifierProvider call(String query, {WarehouseType? byType}) =>
      WarehouseNotifierProvider._(
        argument: (query, byType: byType),
        from: this,
      );

  @override
  String toString() => r'warehouseProvider';
}

abstract class _$WarehouseNotifier
    extends $AsyncNotifier<PaginatedData<Warehouse>> {
  late final _$args = ref.$arg as (String, {WarehouseType? byType});
  String get query => _$args.$1;
  WarehouseType? get byType => _$args.byType;

  FutureOr<PaginatedData<Warehouse>> build(
    String query, {
    WarehouseType? byType,
  });
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build(_$args.$1, byType: _$args.byType);
    final ref =
        this.ref
            as $Ref<
              AsyncValue<PaginatedData<Warehouse>>,
              PaginatedData<Warehouse>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<PaginatedData<Warehouse>>,
                PaginatedData<Warehouse>
              >,
              AsyncValue<PaginatedData<Warehouse>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(WarehouseMutation)
const warehouseMutationProvider = WarehouseMutationProvider._();

final class WarehouseMutationProvider
    extends $AsyncNotifierProvider<WarehouseMutation, void> {
  const WarehouseMutationProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'warehouseMutationProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$warehouseMutationHash();

  @$internal
  @override
  WarehouseMutation create() => WarehouseMutation();
}

String _$warehouseMutationHash() => r'1f9bedb6b08429c7eb4a31217537c4fad05e8307';

abstract class _$WarehouseMutation extends $AsyncNotifier<void> {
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
