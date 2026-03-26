// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'given_order_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(GivenOrderListNotifier)
const givenOrderListProvider = GivenOrderListNotifierFamily._();

final class GivenOrderListNotifierProvider
    extends
        $AsyncNotifierProvider<
          GivenOrderListNotifier,
          PaginatedData<GivenOrderListItemVm>
        > {
  const GivenOrderListNotifierProvider._({
    required GivenOrderListNotifierFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'givenOrderListProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$givenOrderListNotifierHash();

  @override
  String toString() {
    return r'givenOrderListProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  GivenOrderListNotifier create() => GivenOrderListNotifier();

  @override
  bool operator ==(Object other) {
    return other is GivenOrderListNotifierProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$givenOrderListNotifierHash() =>
    r'd2e90a4016a5d37b55a12f8c97d5073cc6b23053';

final class GivenOrderListNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          GivenOrderListNotifier,
          AsyncValue<PaginatedData<GivenOrderListItemVm>>,
          PaginatedData<GivenOrderListItemVm>,
          FutureOr<PaginatedData<GivenOrderListItemVm>>,
          String
        > {
  const GivenOrderListNotifierFamily._()
    : super(
        retry: null,
        name: r'givenOrderListProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  GivenOrderListNotifierProvider call(String query) =>
      GivenOrderListNotifierProvider._(argument: query, from: this);

  @override
  String toString() => r'givenOrderListProvider';
}

abstract class _$GivenOrderListNotifier
    extends $AsyncNotifier<PaginatedData<GivenOrderListItemVm>> {
  late final _$args = ref.$arg as String;
  String get query => _$args;

  FutureOr<PaginatedData<GivenOrderListItemVm>> build(String query);
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build(_$args);
    final ref =
        this.ref
            as $Ref<
              AsyncValue<PaginatedData<GivenOrderListItemVm>>,
              PaginatedData<GivenOrderListItemVm>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<PaginatedData<GivenOrderListItemVm>>,
                PaginatedData<GivenOrderListItemVm>
              >,
              AsyncValue<PaginatedData<GivenOrderListItemVm>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(GivenOrderByIdNotifier)
const givenOrderByIdProvider = GivenOrderByIdNotifierProvider._();

final class GivenOrderByIdNotifierProvider
    extends
        $AsyncNotifierProvider<
          GivenOrderByIdNotifier,
          GivenOrderHeaderDetailsVm?
        > {
  const GivenOrderByIdNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'givenOrderByIdProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$givenOrderByIdNotifierHash();

  @$internal
  @override
  GivenOrderByIdNotifier create() => GivenOrderByIdNotifier();
}

String _$givenOrderByIdNotifierHash() =>
    r'f38670d305940d206e71eedce43c08f2a4a13ea9';

abstract class _$GivenOrderByIdNotifier
    extends $AsyncNotifier<GivenOrderHeaderDetailsVm?> {
  FutureOr<GivenOrderHeaderDetailsVm?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref
            as $Ref<
              AsyncValue<GivenOrderHeaderDetailsVm?>,
              GivenOrderHeaderDetailsVm?
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<GivenOrderHeaderDetailsVm?>,
                GivenOrderHeaderDetailsVm?
              >,
              AsyncValue<GivenOrderHeaderDetailsVm?>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(GivenOrderMutationNotifier)
const givenOrderMutationProvider = GivenOrderMutationNotifierProvider._();

final class GivenOrderMutationNotifierProvider
    extends $AsyncNotifierProvider<GivenOrderMutationNotifier, void> {
  const GivenOrderMutationNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'givenOrderMutationProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$givenOrderMutationNotifierHash();

  @$internal
  @override
  GivenOrderMutationNotifier create() => GivenOrderMutationNotifier();
}

String _$givenOrderMutationNotifierHash() =>
    r'bd9fb9b816c4349d374d86a6e57fee94b38600d7';

abstract class _$GivenOrderMutationNotifier extends $AsyncNotifier<void> {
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
