// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inter_warehouse_transfer_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(InterWarehouseTransferListNotifier)
const interWarehouseTransferListProvider =
    InterWarehouseTransferListNotifierFamily._();

final class InterWarehouseTransferListNotifierProvider
    extends
        $AsyncNotifierProvider<
          InterWarehouseTransferListNotifier,
          PaginatedData<InterWarehouseTransferListItemVm>
        > {
  const InterWarehouseTransferListNotifierProvider._({
    required InterWarehouseTransferListNotifierFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'interWarehouseTransferListProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() =>
      _$interWarehouseTransferListNotifierHash();

  @override
  String toString() {
    return r'interWarehouseTransferListProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  InterWarehouseTransferListNotifier create() =>
      InterWarehouseTransferListNotifier();

  @override
  bool operator ==(Object other) {
    return other is InterWarehouseTransferListNotifierProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$interWarehouseTransferListNotifierHash() =>
    r'd98df48eee84adecaa133bbbc818f1b97fd85233';

final class InterWarehouseTransferListNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          InterWarehouseTransferListNotifier,
          AsyncValue<PaginatedData<InterWarehouseTransferListItemVm>>,
          PaginatedData<InterWarehouseTransferListItemVm>,
          FutureOr<PaginatedData<InterWarehouseTransferListItemVm>>,
          String
        > {
  const InterWarehouseTransferListNotifierFamily._()
    : super(
        retry: null,
        name: r'interWarehouseTransferListProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  InterWarehouseTransferListNotifierProvider call(String query) =>
      InterWarehouseTransferListNotifierProvider._(argument: query, from: this);

  @override
  String toString() => r'interWarehouseTransferListProvider';
}

abstract class _$InterWarehouseTransferListNotifier
    extends $AsyncNotifier<PaginatedData<InterWarehouseTransferListItemVm>> {
  late final _$args = ref.$arg as String;
  String get query => _$args;

  FutureOr<PaginatedData<InterWarehouseTransferListItemVm>> build(String query);
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build(_$args);
    final ref =
        this.ref
            as $Ref<
              AsyncValue<PaginatedData<InterWarehouseTransferListItemVm>>,
              PaginatedData<InterWarehouseTransferListItemVm>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<PaginatedData<InterWarehouseTransferListItemVm>>,
                PaginatedData<InterWarehouseTransferListItemVm>
              >,
              AsyncValue<PaginatedData<InterWarehouseTransferListItemVm>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(InterWarehouseTransferByIdNotifier)
const interWarehouseTransferByIdProvider =
    InterWarehouseTransferByIdNotifierProvider._();

final class InterWarehouseTransferByIdNotifierProvider
    extends
        $AsyncNotifierProvider<
          InterWarehouseTransferByIdNotifier,
          InterWarehouseTransferHeaderDetailsVm?
        > {
  const InterWarehouseTransferByIdNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'interWarehouseTransferByIdProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() =>
      _$interWarehouseTransferByIdNotifierHash();

  @$internal
  @override
  InterWarehouseTransferByIdNotifier create() =>
      InterWarehouseTransferByIdNotifier();
}

String _$interWarehouseTransferByIdNotifierHash() =>
    r'c1ad23375d3e4cfcc843068859a64e371d941dae';

abstract class _$InterWarehouseTransferByIdNotifier
    extends $AsyncNotifier<InterWarehouseTransferHeaderDetailsVm?> {
  FutureOr<InterWarehouseTransferHeaderDetailsVm?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref
            as $Ref<
              AsyncValue<InterWarehouseTransferHeaderDetailsVm?>,
              InterWarehouseTransferHeaderDetailsVm?
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<InterWarehouseTransferHeaderDetailsVm?>,
                InterWarehouseTransferHeaderDetailsVm?
              >,
              AsyncValue<InterWarehouseTransferHeaderDetailsVm?>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(InterWarehouseTransferMutationNotifier)
const interWarehouseTransferMutationProvider =
    InterWarehouseTransferMutationNotifierProvider._();

final class InterWarehouseTransferMutationNotifierProvider
    extends
        $AsyncNotifierProvider<InterWarehouseTransferMutationNotifier, void> {
  const InterWarehouseTransferMutationNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'interWarehouseTransferMutationProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() =>
      _$interWarehouseTransferMutationNotifierHash();

  @$internal
  @override
  InterWarehouseTransferMutationNotifier create() =>
      InterWarehouseTransferMutationNotifier();
}

String _$interWarehouseTransferMutationNotifierHash() =>
    r'f1ca207dffb96f6441190d9e2c50a65bb22b8a6c';

abstract class _$InterWarehouseTransferMutationNotifier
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
