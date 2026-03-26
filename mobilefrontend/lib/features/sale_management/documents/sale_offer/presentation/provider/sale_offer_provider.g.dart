// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sale_offer_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(SaleOfferListNotifier)
const saleOfferListProvider = SaleOfferListNotifierFamily._();

final class SaleOfferListNotifierProvider
    extends
        $AsyncNotifierProvider<
          SaleOfferListNotifier,
          PaginatedData<SaleOfferListItemVm>
        > {
  const SaleOfferListNotifierProvider._({
    required SaleOfferListNotifierFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'saleOfferListProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$saleOfferListNotifierHash();

  @override
  String toString() {
    return r'saleOfferListProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  SaleOfferListNotifier create() => SaleOfferListNotifier();

  @override
  bool operator ==(Object other) {
    return other is SaleOfferListNotifierProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$saleOfferListNotifierHash() =>
    r'd2cfe1db88668aaca931207a49ffe0d92f6c77db';

final class SaleOfferListNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          SaleOfferListNotifier,
          AsyncValue<PaginatedData<SaleOfferListItemVm>>,
          PaginatedData<SaleOfferListItemVm>,
          FutureOr<PaginatedData<SaleOfferListItemVm>>,
          String
        > {
  const SaleOfferListNotifierFamily._()
    : super(
        retry: null,
        name: r'saleOfferListProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  SaleOfferListNotifierProvider call(String query) =>
      SaleOfferListNotifierProvider._(argument: query, from: this);

  @override
  String toString() => r'saleOfferListProvider';
}

abstract class _$SaleOfferListNotifier
    extends $AsyncNotifier<PaginatedData<SaleOfferListItemVm>> {
  late final _$args = ref.$arg as String;
  String get query => _$args;

  FutureOr<PaginatedData<SaleOfferListItemVm>> build(String query);
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build(_$args);
    final ref =
        this.ref
            as $Ref<
              AsyncValue<PaginatedData<SaleOfferListItemVm>>,
              PaginatedData<SaleOfferListItemVm>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<PaginatedData<SaleOfferListItemVm>>,
                PaginatedData<SaleOfferListItemVm>
              >,
              AsyncValue<PaginatedData<SaleOfferListItemVm>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(SaleOfferByIdNotifier)
const saleOfferByIdProvider = SaleOfferByIdNotifierProvider._();

final class SaleOfferByIdNotifierProvider
    extends
        $AsyncNotifierProvider<
          SaleOfferByIdNotifier,
          SaleOfferHeaderDetailsVm?
        > {
  const SaleOfferByIdNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'saleOfferByIdProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$saleOfferByIdNotifierHash();

  @$internal
  @override
  SaleOfferByIdNotifier create() => SaleOfferByIdNotifier();
}

String _$saleOfferByIdNotifierHash() =>
    r'21646a24bf7f5c12de333af1f72d22c285b529e6';

abstract class _$SaleOfferByIdNotifier
    extends $AsyncNotifier<SaleOfferHeaderDetailsVm?> {
  FutureOr<SaleOfferHeaderDetailsVm?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref
            as $Ref<
              AsyncValue<SaleOfferHeaderDetailsVm?>,
              SaleOfferHeaderDetailsVm?
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<SaleOfferHeaderDetailsVm?>,
                SaleOfferHeaderDetailsVm?
              >,
              AsyncValue<SaleOfferHeaderDetailsVm?>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(SaleOfferMutationNotifier)
const saleOfferMutationProvider = SaleOfferMutationNotifierProvider._();

final class SaleOfferMutationNotifierProvider
    extends $AsyncNotifierProvider<SaleOfferMutationNotifier, void> {
  const SaleOfferMutationNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'saleOfferMutationProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$saleOfferMutationNotifierHash();

  @$internal
  @override
  SaleOfferMutationNotifier create() => SaleOfferMutationNotifier();
}

String _$saleOfferMutationNotifierHash() =>
    r'544c1273632de9e6c29c9a39d473f8fb8151f85c';

abstract class _$SaleOfferMutationNotifier extends $AsyncNotifier<void> {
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
