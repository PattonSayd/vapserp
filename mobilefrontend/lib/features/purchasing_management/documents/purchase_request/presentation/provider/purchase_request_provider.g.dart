// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'purchase_request_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(PurchaseRequestListNotifier)
const purchaseRequestListProvider = PurchaseRequestListNotifierFamily._();

final class PurchaseRequestListNotifierProvider
    extends
        $AsyncNotifierProvider<
          PurchaseRequestListNotifier,
          PaginatedData<PurchaseRequestListItemVm>
        > {
  const PurchaseRequestListNotifierProvider._({
    required PurchaseRequestListNotifierFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'purchaseRequestListProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$purchaseRequestListNotifierHash();

  @override
  String toString() {
    return r'purchaseRequestListProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  PurchaseRequestListNotifier create() => PurchaseRequestListNotifier();

  @override
  bool operator ==(Object other) {
    return other is PurchaseRequestListNotifierProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$purchaseRequestListNotifierHash() =>
    r'2d6cb97bf1b7824d802eb0d2aecb0e8b97825e08';

final class PurchaseRequestListNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          PurchaseRequestListNotifier,
          AsyncValue<PaginatedData<PurchaseRequestListItemVm>>,
          PaginatedData<PurchaseRequestListItemVm>,
          FutureOr<PaginatedData<PurchaseRequestListItemVm>>,
          String
        > {
  const PurchaseRequestListNotifierFamily._()
    : super(
        retry: null,
        name: r'purchaseRequestListProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  PurchaseRequestListNotifierProvider call(String query) =>
      PurchaseRequestListNotifierProvider._(argument: query, from: this);

  @override
  String toString() => r'purchaseRequestListProvider';
}

abstract class _$PurchaseRequestListNotifier
    extends $AsyncNotifier<PaginatedData<PurchaseRequestListItemVm>> {
  late final _$args = ref.$arg as String;
  String get query => _$args;

  FutureOr<PaginatedData<PurchaseRequestListItemVm>> build(String query);
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build(_$args);
    final ref =
        this.ref
            as $Ref<
              AsyncValue<PaginatedData<PurchaseRequestListItemVm>>,
              PaginatedData<PurchaseRequestListItemVm>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<PaginatedData<PurchaseRequestListItemVm>>,
                PaginatedData<PurchaseRequestListItemVm>
              >,
              AsyncValue<PaginatedData<PurchaseRequestListItemVm>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(PurchaseRequestByIdNotifier)
const purchaseRequestByIdProvider = PurchaseRequestByIdNotifierProvider._();

final class PurchaseRequestByIdNotifierProvider
    extends
        $AsyncNotifierProvider<
          PurchaseRequestByIdNotifier,
          PurchaseRequestHeaderDetailsVm?
        > {
  const PurchaseRequestByIdNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'purchaseRequestByIdProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$purchaseRequestByIdNotifierHash();

  @$internal
  @override
  PurchaseRequestByIdNotifier create() => PurchaseRequestByIdNotifier();
}

String _$purchaseRequestByIdNotifierHash() =>
    r'c053ec8e4635abd194f0a9f01c1b6fd5be1d0515';

abstract class _$PurchaseRequestByIdNotifier
    extends $AsyncNotifier<PurchaseRequestHeaderDetailsVm?> {
  FutureOr<PurchaseRequestHeaderDetailsVm?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref
            as $Ref<
              AsyncValue<PurchaseRequestHeaderDetailsVm?>,
              PurchaseRequestHeaderDetailsVm?
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<PurchaseRequestHeaderDetailsVm?>,
                PurchaseRequestHeaderDetailsVm?
              >,
              AsyncValue<PurchaseRequestHeaderDetailsVm?>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(PurchaseRequestMutationNotifier)
const purchaseRequestMutationProvider =
    PurchaseRequestMutationNotifierProvider._();

final class PurchaseRequestMutationNotifierProvider
    extends $AsyncNotifierProvider<PurchaseRequestMutationNotifier, void> {
  const PurchaseRequestMutationNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'purchaseRequestMutationProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$purchaseRequestMutationNotifierHash();

  @$internal
  @override
  PurchaseRequestMutationNotifier create() => PurchaseRequestMutationNotifier();
}

String _$purchaseRequestMutationNotifierHash() =>
    r'9161fc221889c18f82e9782cfdeb1076ab2e2974';

abstract class _$PurchaseRequestMutationNotifier extends $AsyncNotifier<void> {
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
