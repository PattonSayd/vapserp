// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'consumable_exit_warehouse_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ConsumableExitWarehouseListNotifier)
const consumableExitWarehouseListProvider =
    ConsumableExitWarehouseListNotifierFamily._();

final class ConsumableExitWarehouseListNotifierProvider
    extends
        $AsyncNotifierProvider<
          ConsumableExitWarehouseListNotifier,
          PaginatedData<DocumentBaseViewModel>
        > {
  const ConsumableExitWarehouseListNotifierProvider._({
    required ConsumableExitWarehouseListNotifierFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'consumableExitWarehouseListProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() =>
      _$consumableExitWarehouseListNotifierHash();

  @override
  String toString() {
    return r'consumableExitWarehouseListProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  ConsumableExitWarehouseListNotifier create() =>
      ConsumableExitWarehouseListNotifier();

  @override
  bool operator ==(Object other) {
    return other is ConsumableExitWarehouseListNotifierProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$consumableExitWarehouseListNotifierHash() =>
    r'530bd5ad55975bb21e76ecbc2e89a3c8f437dca4';

final class ConsumableExitWarehouseListNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          ConsumableExitWarehouseListNotifier,
          AsyncValue<PaginatedData<DocumentBaseViewModel>>,
          PaginatedData<DocumentBaseViewModel>,
          FutureOr<PaginatedData<DocumentBaseViewModel>>,
          String
        > {
  const ConsumableExitWarehouseListNotifierFamily._()
    : super(
        retry: null,
        name: r'consumableExitWarehouseListProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ConsumableExitWarehouseListNotifierProvider call(String query) =>
      ConsumableExitWarehouseListNotifierProvider._(
        argument: query,
        from: this,
      );

  @override
  String toString() => r'consumableExitWarehouseListProvider';
}

abstract class _$ConsumableExitWarehouseListNotifier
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

@ProviderFor(ConsumableExitWarehouseByIdNotifier)
const consumableExitWarehouseByIdProvider =
    ConsumableExitWarehouseByIdNotifierProvider._();

final class ConsumableExitWarehouseByIdNotifierProvider
    extends
        $AsyncNotifierProvider<
          ConsumableExitWarehouseByIdNotifier,
          CountExitWarehouseHeaderDetailsVm?
        > {
  const ConsumableExitWarehouseByIdNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'consumableExitWarehouseByIdProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() =>
      _$consumableExitWarehouseByIdNotifierHash();

  @$internal
  @override
  ConsumableExitWarehouseByIdNotifier create() =>
      ConsumableExitWarehouseByIdNotifier();
}

String _$consumableExitWarehouseByIdNotifierHash() =>
    r'76a7b385a43d92d19fdc122683adb95b1cfb7c31';

abstract class _$ConsumableExitWarehouseByIdNotifier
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

@ProviderFor(ConsumableExitWarehouseMutationNotifier)
const consumableExitWarehouseMutationProvider =
    ConsumableExitWarehouseMutationNotifierProvider._();

final class ConsumableExitWarehouseMutationNotifierProvider
    extends
        $AsyncNotifierProvider<ConsumableExitWarehouseMutationNotifier, void> {
  const ConsumableExitWarehouseMutationNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'consumableExitWarehouseMutationProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() =>
      _$consumableExitWarehouseMutationNotifierHash();

  @$internal
  @override
  ConsumableExitWarehouseMutationNotifier create() =>
      ConsumableExitWarehouseMutationNotifier();
}

String _$consumableExitWarehouseMutationNotifierHash() =>
    r'a6a1c46c3d9c815946071eecd2775b973048f1b9';

abstract class _$ConsumableExitWarehouseMutationNotifier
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
