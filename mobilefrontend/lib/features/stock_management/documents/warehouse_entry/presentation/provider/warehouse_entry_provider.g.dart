// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'warehouse_entry_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(WarehouseEntryListNotifier)
const warehouseEntryListProvider = WarehouseEntryListNotifierFamily._();

final class WarehouseEntryListNotifierProvider
    extends
        $AsyncNotifierProvider<
          WarehouseEntryListNotifier,
          PaginatedData<DocumentBaseViewModel>
        > {
  const WarehouseEntryListNotifierProvider._({
    required WarehouseEntryListNotifierFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'warehouseEntryListProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$warehouseEntryListNotifierHash();

  @override
  String toString() {
    return r'warehouseEntryListProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  WarehouseEntryListNotifier create() => WarehouseEntryListNotifier();

  @override
  bool operator ==(Object other) {
    return other is WarehouseEntryListNotifierProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$warehouseEntryListNotifierHash() =>
    r'e898a9bf53997def5db7cff7df5166af6332d610';

final class WarehouseEntryListNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          WarehouseEntryListNotifier,
          AsyncValue<PaginatedData<DocumentBaseViewModel>>,
          PaginatedData<DocumentBaseViewModel>,
          FutureOr<PaginatedData<DocumentBaseViewModel>>,
          String
        > {
  const WarehouseEntryListNotifierFamily._()
    : super(
        retry: null,
        name: r'warehouseEntryListProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  WarehouseEntryListNotifierProvider call(String query) =>
      WarehouseEntryListNotifierProvider._(argument: query, from: this);

  @override
  String toString() => r'warehouseEntryListProvider';
}

abstract class _$WarehouseEntryListNotifier
    extends $AsyncNotifier<PaginatedData<DocumentBaseViewModel>> {
  late final _$args = ref.$arg as String;
  String get query => _$args;

  FutureOr<PaginatedData<DocumentBaseViewModel>> build(String query);
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build(_$args);
    final ref =
        this.ref
            as $Ref<
              AsyncValue<PaginatedData<DocumentBaseViewModel>>,
              PaginatedData<DocumentBaseViewModel>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<PaginatedData<DocumentBaseViewModel>>,
                PaginatedData<DocumentBaseViewModel>
              >,
              AsyncValue<PaginatedData<DocumentBaseViewModel>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(WarehouseEntryByIdNotifier)
const warehouseEntryByIdProvider = WarehouseEntryByIdNotifierProvider._();

final class WarehouseEntryByIdNotifierProvider
    extends
        $AsyncNotifierProvider<
          WarehouseEntryByIdNotifier,
          WarehouseEntryHeaderDetailsVm?
        > {
  const WarehouseEntryByIdNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'warehouseEntryByIdProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$warehouseEntryByIdNotifierHash();

  @$internal
  @override
  WarehouseEntryByIdNotifier create() => WarehouseEntryByIdNotifier();
}

String _$warehouseEntryByIdNotifierHash() =>
    r'2ede6c4643e266df1f9deae139be4369aaf1151c';

abstract class _$WarehouseEntryByIdNotifier
    extends $AsyncNotifier<WarehouseEntryHeaderDetailsVm?> {
  FutureOr<WarehouseEntryHeaderDetailsVm?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref
            as $Ref<
              AsyncValue<WarehouseEntryHeaderDetailsVm?>,
              WarehouseEntryHeaderDetailsVm?
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<WarehouseEntryHeaderDetailsVm?>,
                WarehouseEntryHeaderDetailsVm?
              >,
              AsyncValue<WarehouseEntryHeaderDetailsVm?>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(WarehouseEntryMutationNotifier)
const warehouseEntryMutationProvider =
    WarehouseEntryMutationNotifierProvider._();

final class WarehouseEntryMutationNotifierProvider
    extends $AsyncNotifierProvider<WarehouseEntryMutationNotifier, void> {
  const WarehouseEntryMutationNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'warehouseEntryMutationProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$warehouseEntryMutationNotifierHash();

  @$internal
  @override
  WarehouseEntryMutationNotifier create() => WarehouseEntryMutationNotifier();
}

String _$warehouseEntryMutationNotifierHash() =>
    r'3af6adc36f71f29850a45ae51e2682988554a32b';

abstract class _$WarehouseEntryMutationNotifier extends $AsyncNotifier<void> {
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
