// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'purchase_offer_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(PurchaseOfferListNotifier)
const purchaseOfferListProvider = PurchaseOfferListNotifierFamily._();

final class PurchaseOfferListNotifierProvider
    extends
        $AsyncNotifierProvider<
          PurchaseOfferListNotifier,
          PaginatedData<PurchaseOfferListItemVm>
        > {
  const PurchaseOfferListNotifierProvider._({
    required PurchaseOfferListNotifierFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'purchaseOfferListProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$purchaseOfferListNotifierHash();

  @override
  String toString() {
    return r'purchaseOfferListProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  PurchaseOfferListNotifier create() => PurchaseOfferListNotifier();

  @override
  bool operator ==(Object other) {
    return other is PurchaseOfferListNotifierProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$purchaseOfferListNotifierHash() =>
    r'1734bc6453faba887b267861737ee7eae78a925c';

final class PurchaseOfferListNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          PurchaseOfferListNotifier,
          AsyncValue<PaginatedData<PurchaseOfferListItemVm>>,
          PaginatedData<PurchaseOfferListItemVm>,
          FutureOr<PaginatedData<PurchaseOfferListItemVm>>,
          String
        > {
  const PurchaseOfferListNotifierFamily._()
    : super(
        retry: null,
        name: r'purchaseOfferListProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  PurchaseOfferListNotifierProvider call(String query) =>
      PurchaseOfferListNotifierProvider._(argument: query, from: this);

  @override
  String toString() => r'purchaseOfferListProvider';
}

abstract class _$PurchaseOfferListNotifier
    extends $AsyncNotifier<PaginatedData<PurchaseOfferListItemVm>> {
  late final _$args = ref.$arg as String;
  String get query => _$args;

  FutureOr<PaginatedData<PurchaseOfferListItemVm>> build(String query);
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build(_$args);
    final ref =
        this.ref
            as $Ref<
              AsyncValue<PaginatedData<PurchaseOfferListItemVm>>,
              PaginatedData<PurchaseOfferListItemVm>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<PaginatedData<PurchaseOfferListItemVm>>,
                PaginatedData<PurchaseOfferListItemVm>
              >,
              AsyncValue<PaginatedData<PurchaseOfferListItemVm>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(PurchaseOfferByIdNotifier)
const purchaseOfferByIdProvider = PurchaseOfferByIdNotifierProvider._();

final class PurchaseOfferByIdNotifierProvider
    extends
        $AsyncNotifierProvider<
          PurchaseOfferByIdNotifier,
          PurchaseOfferHeaderDetailsVm?
        > {
  const PurchaseOfferByIdNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'purchaseOfferByIdProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$purchaseOfferByIdNotifierHash();

  @$internal
  @override
  PurchaseOfferByIdNotifier create() => PurchaseOfferByIdNotifier();
}

String _$purchaseOfferByIdNotifierHash() =>
    r'565d897686a0f3c2620fc64698d8b56a1885847a';

abstract class _$PurchaseOfferByIdNotifier
    extends $AsyncNotifier<PurchaseOfferHeaderDetailsVm?> {
  FutureOr<PurchaseOfferHeaderDetailsVm?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref
            as $Ref<
              AsyncValue<PurchaseOfferHeaderDetailsVm?>,
              PurchaseOfferHeaderDetailsVm?
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<PurchaseOfferHeaderDetailsVm?>,
                PurchaseOfferHeaderDetailsVm?
              >,
              AsyncValue<PurchaseOfferHeaderDetailsVm?>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(PurchaseOfferMutationNotifier)
const purchaseOfferMutationProvider = PurchaseOfferMutationNotifierProvider._();

final class PurchaseOfferMutationNotifierProvider
    extends $AsyncNotifierProvider<PurchaseOfferMutationNotifier, void> {
  const PurchaseOfferMutationNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'purchaseOfferMutationProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$purchaseOfferMutationNotifierHash();

  @$internal
  @override
  PurchaseOfferMutationNotifier create() => PurchaseOfferMutationNotifier();
}

String _$purchaseOfferMutationNotifierHash() =>
    r'03facf6c48865f65714d2144126f7a14953d94a0';

abstract class _$PurchaseOfferMutationNotifier extends $AsyncNotifier<void> {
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
