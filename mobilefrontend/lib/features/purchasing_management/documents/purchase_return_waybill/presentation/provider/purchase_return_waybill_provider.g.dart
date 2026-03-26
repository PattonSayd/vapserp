// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'purchase_return_waybill_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(PurchaseReturnWaybillListNotifier)
const purchaseReturnWaybillListProvider =
    PurchaseReturnWaybillListNotifierFamily._();

final class PurchaseReturnWaybillListNotifierProvider
    extends
        $AsyncNotifierProvider<
          PurchaseReturnWaybillListNotifier,
          PaginatedData<SaleWaybillVm>
        > {
  const PurchaseReturnWaybillListNotifierProvider._({
    required PurchaseReturnWaybillListNotifierFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'purchaseReturnWaybillListProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() =>
      _$purchaseReturnWaybillListNotifierHash();

  @override
  String toString() {
    return r'purchaseReturnWaybillListProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  PurchaseReturnWaybillListNotifier create() =>
      PurchaseReturnWaybillListNotifier();

  @override
  bool operator ==(Object other) {
    return other is PurchaseReturnWaybillListNotifierProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$purchaseReturnWaybillListNotifierHash() =>
    r'1caa3678f1fafd93c6862f89a76161035b68602f';

final class PurchaseReturnWaybillListNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          PurchaseReturnWaybillListNotifier,
          AsyncValue<PaginatedData<SaleWaybillVm>>,
          PaginatedData<SaleWaybillVm>,
          FutureOr<PaginatedData<SaleWaybillVm>>,
          String
        > {
  const PurchaseReturnWaybillListNotifierFamily._()
    : super(
        retry: null,
        name: r'purchaseReturnWaybillListProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  PurchaseReturnWaybillListNotifierProvider call(String query) =>
      PurchaseReturnWaybillListNotifierProvider._(argument: query, from: this);

  @override
  String toString() => r'purchaseReturnWaybillListProvider';
}

abstract class _$PurchaseReturnWaybillListNotifier
    extends $AsyncNotifier<PaginatedData<SaleWaybillVm>> {
  late final _$args = ref.$arg as String;
  String get query => _$args;

  FutureOr<PaginatedData<SaleWaybillVm>> build(String query);
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build(_$args);
    final ref =
        this.ref
            as $Ref<
              AsyncValue<PaginatedData<SaleWaybillVm>>,
              PaginatedData<SaleWaybillVm>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<PaginatedData<SaleWaybillVm>>,
                PaginatedData<SaleWaybillVm>
              >,
              AsyncValue<PaginatedData<SaleWaybillVm>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(PurchaseReturnWaybillByIdNotifier)
const purchaseReturnWaybillByIdProvider =
    PurchaseReturnWaybillByIdNotifierProvider._();

final class PurchaseReturnWaybillByIdNotifierProvider
    extends
        $AsyncNotifierProvider<
          PurchaseReturnWaybillByIdNotifier,
          SaleWaybillHeaderDetailsVm?
        > {
  const PurchaseReturnWaybillByIdNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'purchaseReturnWaybillByIdProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() =>
      _$purchaseReturnWaybillByIdNotifierHash();

  @$internal
  @override
  PurchaseReturnWaybillByIdNotifier create() =>
      PurchaseReturnWaybillByIdNotifier();
}

String _$purchaseReturnWaybillByIdNotifierHash() =>
    r'0246ccfdcbab195fbee15c844c229e61cf698759';

abstract class _$PurchaseReturnWaybillByIdNotifier
    extends $AsyncNotifier<SaleWaybillHeaderDetailsVm?> {
  FutureOr<SaleWaybillHeaderDetailsVm?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref
            as $Ref<
              AsyncValue<SaleWaybillHeaderDetailsVm?>,
              SaleWaybillHeaderDetailsVm?
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<SaleWaybillHeaderDetailsVm?>,
                SaleWaybillHeaderDetailsVm?
              >,
              AsyncValue<SaleWaybillHeaderDetailsVm?>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(PurchaseReturnWaybillMutationNotifier)
const purchaseReturnWaybillMutationProvider =
    PurchaseReturnWaybillMutationNotifierProvider._();

final class PurchaseReturnWaybillMutationNotifierProvider
    extends
        $AsyncNotifierProvider<PurchaseReturnWaybillMutationNotifier, void> {
  const PurchaseReturnWaybillMutationNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'purchaseReturnWaybillMutationProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() =>
      _$purchaseReturnWaybillMutationNotifierHash();

  @$internal
  @override
  PurchaseReturnWaybillMutationNotifier create() =>
      PurchaseReturnWaybillMutationNotifier();
}

String _$purchaseReturnWaybillMutationNotifierHash() =>
    r'e5533ca1ce9e33bc546e4a2ba810f63de6e2f2e9';

abstract class _$PurchaseReturnWaybillMutationNotifier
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
