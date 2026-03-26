// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inter_warehouse_order_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(InterWarehouseOrderListNotifier)
const interWarehouseOrderListProvider =
    InterWarehouseOrderListNotifierFamily._();

final class InterWarehouseOrderListNotifierProvider
    extends
        $AsyncNotifierProvider<
          InterWarehouseOrderListNotifier,
          PaginatedData<InterWarehouseOrderListItemVm>
        > {
  const InterWarehouseOrderListNotifierProvider._({
    required InterWarehouseOrderListNotifierFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'interWarehouseOrderListProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$interWarehouseOrderListNotifierHash();

  @override
  String toString() {
    return r'interWarehouseOrderListProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  InterWarehouseOrderListNotifier create() => InterWarehouseOrderListNotifier();

  @override
  bool operator ==(Object other) {
    return other is InterWarehouseOrderListNotifierProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$interWarehouseOrderListNotifierHash() =>
    r'589181d2c1f5ced5937072e3dedba97c1e0ca280';

final class InterWarehouseOrderListNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          InterWarehouseOrderListNotifier,
          AsyncValue<PaginatedData<InterWarehouseOrderListItemVm>>,
          PaginatedData<InterWarehouseOrderListItemVm>,
          FutureOr<PaginatedData<InterWarehouseOrderListItemVm>>,
          String
        > {
  const InterWarehouseOrderListNotifierFamily._()
    : super(
        retry: null,
        name: r'interWarehouseOrderListProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  InterWarehouseOrderListNotifierProvider call(String query) =>
      InterWarehouseOrderListNotifierProvider._(argument: query, from: this);

  @override
  String toString() => r'interWarehouseOrderListProvider';
}

abstract class _$InterWarehouseOrderListNotifier
    extends $AsyncNotifier<PaginatedData<InterWarehouseOrderListItemVm>> {
  late final _$args = ref.$arg as String;
  String get query => _$args;

  FutureOr<PaginatedData<InterWarehouseOrderListItemVm>> build(String query);
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build(_$args);
    final ref =
        this.ref
            as $Ref<
              AsyncValue<PaginatedData<InterWarehouseOrderListItemVm>>,
              PaginatedData<InterWarehouseOrderListItemVm>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<PaginatedData<InterWarehouseOrderListItemVm>>,
                PaginatedData<InterWarehouseOrderListItemVm>
              >,
              AsyncValue<PaginatedData<InterWarehouseOrderListItemVm>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(InterWarehouseOrderByIdNotifier)
const interWarehouseOrderByIdProvider =
    InterWarehouseOrderByIdNotifierProvider._();

final class InterWarehouseOrderByIdNotifierProvider
    extends
        $AsyncNotifierProvider<
          InterWarehouseOrderByIdNotifier,
          InterWarehouseOrderHeaderDetailsVm?
        > {
  const InterWarehouseOrderByIdNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'interWarehouseOrderByIdProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$interWarehouseOrderByIdNotifierHash();

  @$internal
  @override
  InterWarehouseOrderByIdNotifier create() => InterWarehouseOrderByIdNotifier();
}

String _$interWarehouseOrderByIdNotifierHash() =>
    r'69963713048a12c6d6954ca556c49ed885703b29';

abstract class _$InterWarehouseOrderByIdNotifier
    extends $AsyncNotifier<InterWarehouseOrderHeaderDetailsVm?> {
  FutureOr<InterWarehouseOrderHeaderDetailsVm?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref
            as $Ref<
              AsyncValue<InterWarehouseOrderHeaderDetailsVm?>,
              InterWarehouseOrderHeaderDetailsVm?
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<InterWarehouseOrderHeaderDetailsVm?>,
                InterWarehouseOrderHeaderDetailsVm?
              >,
              AsyncValue<InterWarehouseOrderHeaderDetailsVm?>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(InterWarehouseOrderMutationNotifier)
const interWarehouseOrderMutationProvider =
    InterWarehouseOrderMutationNotifierProvider._();

final class InterWarehouseOrderMutationNotifierProvider
    extends $AsyncNotifierProvider<InterWarehouseOrderMutationNotifier, void> {
  const InterWarehouseOrderMutationNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'interWarehouseOrderMutationProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() =>
      _$interWarehouseOrderMutationNotifierHash();

  @$internal
  @override
  InterWarehouseOrderMutationNotifier create() =>
      InterWarehouseOrderMutationNotifier();
}

String _$interWarehouseOrderMutationNotifierHash() =>
    r'e5c6957add0a5f3b344a0e736fa24eebe3c98fc0';

abstract class _$InterWarehouseOrderMutationNotifier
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
