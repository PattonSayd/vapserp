// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'count_entry_warehouse_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CountEntryWarehouseListNotifier)
const countEntryWarehouseListProvider =
    CountEntryWarehouseListNotifierFamily._();

final class CountEntryWarehouseListNotifierProvider
    extends
        $AsyncNotifierProvider<
          CountEntryWarehouseListNotifier,
          PaginatedData<DocumentBaseViewModel>
        > {
  const CountEntryWarehouseListNotifierProvider._({
    required CountEntryWarehouseListNotifierFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'countEntryWarehouseListProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$countEntryWarehouseListNotifierHash();

  @override
  String toString() {
    return r'countEntryWarehouseListProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  CountEntryWarehouseListNotifier create() => CountEntryWarehouseListNotifier();

  @override
  bool operator ==(Object other) {
    return other is CountEntryWarehouseListNotifierProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$countEntryWarehouseListNotifierHash() =>
    r'2eba5b44789a7c20886b21ca28404bf9d6afb3dc';

final class CountEntryWarehouseListNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          CountEntryWarehouseListNotifier,
          AsyncValue<PaginatedData<DocumentBaseViewModel>>,
          PaginatedData<DocumentBaseViewModel>,
          FutureOr<PaginatedData<DocumentBaseViewModel>>,
          String
        > {
  const CountEntryWarehouseListNotifierFamily._()
    : super(
        retry: null,
        name: r'countEntryWarehouseListProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  CountEntryWarehouseListNotifierProvider call(String query) =>
      CountEntryWarehouseListNotifierProvider._(argument: query, from: this);

  @override
  String toString() => r'countEntryWarehouseListProvider';
}

abstract class _$CountEntryWarehouseListNotifier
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

@ProviderFor(CountEntryWarehouseByIdNotifier)
const countEntryWarehouseByIdProvider =
    CountEntryWarehouseByIdNotifierProvider._();

final class CountEntryWarehouseByIdNotifierProvider
    extends
        $AsyncNotifierProvider<
          CountEntryWarehouseByIdNotifier,
          CountEntryWarehouseHeaderDetailsVm?
        > {
  const CountEntryWarehouseByIdNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'countEntryWarehouseByIdProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$countEntryWarehouseByIdNotifierHash();

  @$internal
  @override
  CountEntryWarehouseByIdNotifier create() => CountEntryWarehouseByIdNotifier();
}

String _$countEntryWarehouseByIdNotifierHash() =>
    r'642fc16b4f6620e5f1fcc7dd399ee22efe6ca901';

abstract class _$CountEntryWarehouseByIdNotifier
    extends $AsyncNotifier<CountEntryWarehouseHeaderDetailsVm?> {
  FutureOr<CountEntryWarehouseHeaderDetailsVm?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref
            as $Ref<
              AsyncValue<CountEntryWarehouseHeaderDetailsVm?>,
              CountEntryWarehouseHeaderDetailsVm?
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<CountEntryWarehouseHeaderDetailsVm?>,
                CountEntryWarehouseHeaderDetailsVm?
              >,
              AsyncValue<CountEntryWarehouseHeaderDetailsVm?>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(CountEntryWarehouseMutationNotifier)
const countEntryWarehouseMutationProvider =
    CountEntryWarehouseMutationNotifierProvider._();

final class CountEntryWarehouseMutationNotifierProvider
    extends $AsyncNotifierProvider<CountEntryWarehouseMutationNotifier, void> {
  const CountEntryWarehouseMutationNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'countEntryWarehouseMutationProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() =>
      _$countEntryWarehouseMutationNotifierHash();

  @$internal
  @override
  CountEntryWarehouseMutationNotifier create() =>
      CountEntryWarehouseMutationNotifier();
}

String _$countEntryWarehouseMutationNotifierHash() =>
    r'7d2b94f4f2c56f438d4d28d922bc6746f6ea79f9';

abstract class _$CountEntryWarehouseMutationNotifier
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
