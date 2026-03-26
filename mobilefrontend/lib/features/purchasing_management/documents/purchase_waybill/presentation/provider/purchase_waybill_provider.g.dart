// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'purchase_waybill_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(PurchaseWaybillListNotifier)
const purchaseWaybillListProvider = PurchaseWaybillListNotifierFamily._();

final class PurchaseWaybillListNotifierProvider
    extends
        $AsyncNotifierProvider<
          PurchaseWaybillListNotifier,
          PaginatedData<PurchaseWaybillListItemVm>
        > {
  const PurchaseWaybillListNotifierProvider._({
    required PurchaseWaybillListNotifierFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'purchaseWaybillListProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$purchaseWaybillListNotifierHash();

  @override
  String toString() {
    return r'purchaseWaybillListProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  PurchaseWaybillListNotifier create() => PurchaseWaybillListNotifier();

  @override
  bool operator ==(Object other) {
    return other is PurchaseWaybillListNotifierProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$purchaseWaybillListNotifierHash() =>
    r'3e006ff6756e19dd2260d4baa91794104a248b40';

final class PurchaseWaybillListNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          PurchaseWaybillListNotifier,
          AsyncValue<PaginatedData<PurchaseWaybillListItemVm>>,
          PaginatedData<PurchaseWaybillListItemVm>,
          FutureOr<PaginatedData<PurchaseWaybillListItemVm>>,
          String
        > {
  const PurchaseWaybillListNotifierFamily._()
    : super(
        retry: null,
        name: r'purchaseWaybillListProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  PurchaseWaybillListNotifierProvider call(String query) =>
      PurchaseWaybillListNotifierProvider._(argument: query, from: this);

  @override
  String toString() => r'purchaseWaybillListProvider';
}

abstract class _$PurchaseWaybillListNotifier
    extends $AsyncNotifier<PaginatedData<PurchaseWaybillListItemVm>> {
  late final _$args = ref.$arg as String;
  String get query => _$args;

  FutureOr<PaginatedData<PurchaseWaybillListItemVm>> build(String query);
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build(_$args);
    final ref =
        this.ref
            as $Ref<
              AsyncValue<PaginatedData<PurchaseWaybillListItemVm>>,
              PaginatedData<PurchaseWaybillListItemVm>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<PaginatedData<PurchaseWaybillListItemVm>>,
                PaginatedData<PurchaseWaybillListItemVm>
              >,
              AsyncValue<PaginatedData<PurchaseWaybillListItemVm>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(PurchaseWaybillByIdNotifier)
const purchaseWaybillByIdProvider = PurchaseWaybillByIdNotifierProvider._();

final class PurchaseWaybillByIdNotifierProvider
    extends
        $AsyncNotifierProvider<
          PurchaseWaybillByIdNotifier,
          PurchaseWaybillHeaderDetailsVm?
        > {
  const PurchaseWaybillByIdNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'purchaseWaybillByIdProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$purchaseWaybillByIdNotifierHash();

  @$internal
  @override
  PurchaseWaybillByIdNotifier create() => PurchaseWaybillByIdNotifier();
}

String _$purchaseWaybillByIdNotifierHash() =>
    r'38a8ff11068ce01f2038acaf2af2a095568af015';

abstract class _$PurchaseWaybillByIdNotifier
    extends $AsyncNotifier<PurchaseWaybillHeaderDetailsVm?> {
  FutureOr<PurchaseWaybillHeaderDetailsVm?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref
            as $Ref<
              AsyncValue<PurchaseWaybillHeaderDetailsVm?>,
              PurchaseWaybillHeaderDetailsVm?
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<PurchaseWaybillHeaderDetailsVm?>,
                PurchaseWaybillHeaderDetailsVm?
              >,
              AsyncValue<PurchaseWaybillHeaderDetailsVm?>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(PurchaseWaybillMutationNotifier)
const purchaseWaybillMutationProvider =
    PurchaseWaybillMutationNotifierProvider._();

final class PurchaseWaybillMutationNotifierProvider
    extends $AsyncNotifierProvider<PurchaseWaybillMutationNotifier, void> {
  const PurchaseWaybillMutationNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'purchaseWaybillMutationProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$purchaseWaybillMutationNotifierHash();

  @$internal
  @override
  PurchaseWaybillMutationNotifier create() => PurchaseWaybillMutationNotifier();
}

String _$purchaseWaybillMutationNotifierHash() =>
    r'b3bd7a2375f8f74b06df03cc48e9bdc0ae08e4ab';

abstract class _$PurchaseWaybillMutationNotifier extends $AsyncNotifier<void> {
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
