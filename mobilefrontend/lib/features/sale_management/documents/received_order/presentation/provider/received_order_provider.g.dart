// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'received_order_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ReceivedOrderListNotifier)
const receivedOrderListProvider = ReceivedOrderListNotifierFamily._();

final class ReceivedOrderListNotifierProvider
    extends
        $AsyncNotifierProvider<
          ReceivedOrderListNotifier,
          PaginatedData<ReceivedOrderListItemVm>
        > {
  const ReceivedOrderListNotifierProvider._({
    required ReceivedOrderListNotifierFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'receivedOrderListProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$receivedOrderListNotifierHash();

  @override
  String toString() {
    return r'receivedOrderListProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  ReceivedOrderListNotifier create() => ReceivedOrderListNotifier();

  @override
  bool operator ==(Object other) {
    return other is ReceivedOrderListNotifierProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$receivedOrderListNotifierHash() =>
    r'0472ba202312b03a8cf4333edaebf2659f0a6a4a';

final class ReceivedOrderListNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          ReceivedOrderListNotifier,
          AsyncValue<PaginatedData<ReceivedOrderListItemVm>>,
          PaginatedData<ReceivedOrderListItemVm>,
          FutureOr<PaginatedData<ReceivedOrderListItemVm>>,
          String
        > {
  const ReceivedOrderListNotifierFamily._()
    : super(
        retry: null,
        name: r'receivedOrderListProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ReceivedOrderListNotifierProvider call(String query) =>
      ReceivedOrderListNotifierProvider._(argument: query, from: this);

  @override
  String toString() => r'receivedOrderListProvider';
}

abstract class _$ReceivedOrderListNotifier
    extends $AsyncNotifier<PaginatedData<ReceivedOrderListItemVm>> {
  late final _$args = ref.$arg as String;
  String get query => _$args;

  FutureOr<PaginatedData<ReceivedOrderListItemVm>> build(String query);
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build(_$args);
    final ref =
        this.ref
            as $Ref<
              AsyncValue<PaginatedData<ReceivedOrderListItemVm>>,
              PaginatedData<ReceivedOrderListItemVm>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<PaginatedData<ReceivedOrderListItemVm>>,
                PaginatedData<ReceivedOrderListItemVm>
              >,
              AsyncValue<PaginatedData<ReceivedOrderListItemVm>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(ReceivedOrderByIdNotifier)
const receivedOrderByIdProvider = ReceivedOrderByIdNotifierProvider._();

final class ReceivedOrderByIdNotifierProvider
    extends
        $AsyncNotifierProvider<
          ReceivedOrderByIdNotifier,
          ReceivedOrderHeaderDetailsVm?
        > {
  const ReceivedOrderByIdNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'receivedOrderByIdProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$receivedOrderByIdNotifierHash();

  @$internal
  @override
  ReceivedOrderByIdNotifier create() => ReceivedOrderByIdNotifier();
}

String _$receivedOrderByIdNotifierHash() =>
    r'e6915a807714fc9f85d1137f1c3da780eac8e25d';

abstract class _$ReceivedOrderByIdNotifier
    extends $AsyncNotifier<ReceivedOrderHeaderDetailsVm?> {
  FutureOr<ReceivedOrderHeaderDetailsVm?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref
            as $Ref<
              AsyncValue<ReceivedOrderHeaderDetailsVm?>,
              ReceivedOrderHeaderDetailsVm?
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<ReceivedOrderHeaderDetailsVm?>,
                ReceivedOrderHeaderDetailsVm?
              >,
              AsyncValue<ReceivedOrderHeaderDetailsVm?>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(ReceivedOrderMutationNotifier)
const receivedOrderMutationProvider = ReceivedOrderMutationNotifierProvider._();

final class ReceivedOrderMutationNotifierProvider
    extends $AsyncNotifierProvider<ReceivedOrderMutationNotifier, void> {
  const ReceivedOrderMutationNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'receivedOrderMutationProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$receivedOrderMutationNotifierHash();

  @$internal
  @override
  ReceivedOrderMutationNotifier create() => ReceivedOrderMutationNotifier();
}

String _$receivedOrderMutationNotifierHash() =>
    r'8bd5595ff14978f71d38d3a7d7ff418ce77ae5e5';

abstract class _$ReceivedOrderMutationNotifier extends $AsyncNotifier<void> {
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
