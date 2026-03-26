// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'count_exit_warehouse_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CountExitWarehouseListNotifier)
const countExitWarehouseListProvider = CountExitWarehouseListNotifierFamily._();

final class CountExitWarehouseListNotifierProvider
    extends
        $AsyncNotifierProvider<
          CountExitWarehouseListNotifier,
          PaginatedData<DocumentBaseViewModel>
        > {
  const CountExitWarehouseListNotifierProvider._({
    required CountExitWarehouseListNotifierFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'countExitWarehouseListProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$countExitWarehouseListNotifierHash();

  @override
  String toString() {
    return r'countExitWarehouseListProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  CountExitWarehouseListNotifier create() => CountExitWarehouseListNotifier();

  @override
  bool operator ==(Object other) {
    return other is CountExitWarehouseListNotifierProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$countExitWarehouseListNotifierHash() =>
    r'f219e611cb9cc9cc2dfbf5dbba2a472d2a2a32d9';

final class CountExitWarehouseListNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          CountExitWarehouseListNotifier,
          AsyncValue<PaginatedData<DocumentBaseViewModel>>,
          PaginatedData<DocumentBaseViewModel>,
          FutureOr<PaginatedData<DocumentBaseViewModel>>,
          String
        > {
  const CountExitWarehouseListNotifierFamily._()
    : super(
        retry: null,
        name: r'countExitWarehouseListProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  CountExitWarehouseListNotifierProvider call(String query) =>
      CountExitWarehouseListNotifierProvider._(argument: query, from: this);

  @override
  String toString() => r'countExitWarehouseListProvider';
}

abstract class _$CountExitWarehouseListNotifier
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

@ProviderFor(CountExitWarehouseByIdNotifier)
const countExitWarehouseByIdProvider =
    CountExitWarehouseByIdNotifierProvider._();

final class CountExitWarehouseByIdNotifierProvider
    extends
        $AsyncNotifierProvider<
          CountExitWarehouseByIdNotifier,
          CountExitWarehouseHeaderDetailsVm?
        > {
  const CountExitWarehouseByIdNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'countExitWarehouseByIdProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$countExitWarehouseByIdNotifierHash();

  @$internal
  @override
  CountExitWarehouseByIdNotifier create() => CountExitWarehouseByIdNotifier();
}

String _$countExitWarehouseByIdNotifierHash() =>
    r'71475af5ec0e2eae498bcac4e945edc77ba4a21c';

abstract class _$CountExitWarehouseByIdNotifier
    extends $AsyncNotifier<CountExitWarehouseHeaderDetailsVm?> {
  FutureOr<CountExitWarehouseHeaderDetailsVm?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref
            as $Ref<
              AsyncValue<CountExitWarehouseHeaderDetailsVm?>,
              CountExitWarehouseHeaderDetailsVm?
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<CountExitWarehouseHeaderDetailsVm?>,
                CountExitWarehouseHeaderDetailsVm?
              >,
              AsyncValue<CountExitWarehouseHeaderDetailsVm?>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(CountExitWarehouseMutationNotifier)
const countExitWarehouseMutationProvider =
    CountExitWarehouseMutationNotifierProvider._();

final class CountExitWarehouseMutationNotifierProvider
    extends $AsyncNotifierProvider<CountExitWarehouseMutationNotifier, void> {
  const CountExitWarehouseMutationNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'countExitWarehouseMutationProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() =>
      _$countExitWarehouseMutationNotifierHash();

  @$internal
  @override
  CountExitWarehouseMutationNotifier create() =>
      CountExitWarehouseMutationNotifier();
}

String _$countExitWarehouseMutationNotifierHash() =>
    r'767447b219ade235081047fc8cc23656724a4c7c';

abstract class _$CountExitWarehouseMutationNotifier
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
