// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inter_warehouse_shipping_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(InterWarehouseShippingListNotifier)
const interWarehouseShippingListProvider =
    InterWarehouseShippingListNotifierFamily._();

final class InterWarehouseShippingListNotifierProvider
    extends
        $AsyncNotifierProvider<
          InterWarehouseShippingListNotifier,
          PaginatedData<InterWarehouseShippingListItemVm>
        > {
  const InterWarehouseShippingListNotifierProvider._({
    required InterWarehouseShippingListNotifierFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'interWarehouseShippingListProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() =>
      _$interWarehouseShippingListNotifierHash();

  @override
  String toString() {
    return r'interWarehouseShippingListProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  InterWarehouseShippingListNotifier create() =>
      InterWarehouseShippingListNotifier();

  @override
  bool operator ==(Object other) {
    return other is InterWarehouseShippingListNotifierProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$interWarehouseShippingListNotifierHash() =>
    r'748369cd4695b4494b8af7a77348ed44aa448b85';

final class InterWarehouseShippingListNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          InterWarehouseShippingListNotifier,
          AsyncValue<PaginatedData<InterWarehouseShippingListItemVm>>,
          PaginatedData<InterWarehouseShippingListItemVm>,
          FutureOr<PaginatedData<InterWarehouseShippingListItemVm>>,
          String
        > {
  const InterWarehouseShippingListNotifierFamily._()
    : super(
        retry: null,
        name: r'interWarehouseShippingListProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  InterWarehouseShippingListNotifierProvider call(String query) =>
      InterWarehouseShippingListNotifierProvider._(argument: query, from: this);

  @override
  String toString() => r'interWarehouseShippingListProvider';
}

abstract class _$InterWarehouseShippingListNotifier
    extends $AsyncNotifier<PaginatedData<InterWarehouseShippingListItemVm>> {
  late final _$args = ref.$arg as String;
  String get query => _$args;

  FutureOr<PaginatedData<InterWarehouseShippingListItemVm>> build(String query);
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build(_$args);
    final ref =
        this.ref
            as $Ref<
              AsyncValue<PaginatedData<InterWarehouseShippingListItemVm>>,
              PaginatedData<InterWarehouseShippingListItemVm>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<PaginatedData<InterWarehouseShippingListItemVm>>,
                PaginatedData<InterWarehouseShippingListItemVm>
              >,
              AsyncValue<PaginatedData<InterWarehouseShippingListItemVm>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(InterWarehouseShippingByIdNotifier)
const interWarehouseShippingByIdProvider =
    InterWarehouseShippingByIdNotifierProvider._();

final class InterWarehouseShippingByIdNotifierProvider
    extends
        $AsyncNotifierProvider<
          InterWarehouseShippingByIdNotifier,
          InterWarehouseShippingHeaderDetailsVm?
        > {
  const InterWarehouseShippingByIdNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'interWarehouseShippingByIdProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() =>
      _$interWarehouseShippingByIdNotifierHash();

  @$internal
  @override
  InterWarehouseShippingByIdNotifier create() =>
      InterWarehouseShippingByIdNotifier();
}

String _$interWarehouseShippingByIdNotifierHash() =>
    r'227f51f504ff9c23b181c072294f9fe181e66aa4';

abstract class _$InterWarehouseShippingByIdNotifier
    extends $AsyncNotifier<InterWarehouseShippingHeaderDetailsVm?> {
  FutureOr<InterWarehouseShippingHeaderDetailsVm?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref
            as $Ref<
              AsyncValue<InterWarehouseShippingHeaderDetailsVm?>,
              InterWarehouseShippingHeaderDetailsVm?
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<InterWarehouseShippingHeaderDetailsVm?>,
                InterWarehouseShippingHeaderDetailsVm?
              >,
              AsyncValue<InterWarehouseShippingHeaderDetailsVm?>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(InterWarehouseShippingMutationNotifier)
const interWarehouseShippingMutationProvider =
    InterWarehouseShippingMutationNotifierProvider._();

final class InterWarehouseShippingMutationNotifierProvider
    extends
        $AsyncNotifierProvider<InterWarehouseShippingMutationNotifier, void> {
  const InterWarehouseShippingMutationNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'interWarehouseShippingMutationProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() =>
      _$interWarehouseShippingMutationNotifierHash();

  @$internal
  @override
  InterWarehouseShippingMutationNotifier create() =>
      InterWarehouseShippingMutationNotifier();
}

String _$interWarehouseShippingMutationNotifierHash() =>
    r'dcb8cd46827de3011b2181e6dde7833d1917b86f';

abstract class _$InterWarehouseShippingMutationNotifier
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
