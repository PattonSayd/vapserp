// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sale_return_waybill_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(SaleReturnWaybillListNotifier)
const saleReturnWaybillListProvider = SaleReturnWaybillListNotifierFamily._();

final class SaleReturnWaybillListNotifierProvider
    extends
        $AsyncNotifierProvider<
          SaleReturnWaybillListNotifier,
          PaginatedData<PurchaseWaybillListItemVm>
        > {
  const SaleReturnWaybillListNotifierProvider._({
    required SaleReturnWaybillListNotifierFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'saleReturnWaybillListProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$saleReturnWaybillListNotifierHash();

  @override
  String toString() {
    return r'saleReturnWaybillListProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  SaleReturnWaybillListNotifier create() => SaleReturnWaybillListNotifier();

  @override
  bool operator ==(Object other) {
    return other is SaleReturnWaybillListNotifierProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$saleReturnWaybillListNotifierHash() =>
    r'57d9e6e2c169ba9443b77bbe7b5febbaac72e7f4';

final class SaleReturnWaybillListNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          SaleReturnWaybillListNotifier,
          AsyncValue<PaginatedData<PurchaseWaybillListItemVm>>,
          PaginatedData<PurchaseWaybillListItemVm>,
          FutureOr<PaginatedData<PurchaseWaybillListItemVm>>,
          String
        > {
  const SaleReturnWaybillListNotifierFamily._()
    : super(
        retry: null,
        name: r'saleReturnWaybillListProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  SaleReturnWaybillListNotifierProvider call(String query) =>
      SaleReturnWaybillListNotifierProvider._(argument: query, from: this);

  @override
  String toString() => r'saleReturnWaybillListProvider';
}

abstract class _$SaleReturnWaybillListNotifier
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

@ProviderFor(SaleReturnWaybillByIdNotifier)
const saleReturnWaybillByIdProvider = SaleReturnWaybillByIdNotifierProvider._();

final class SaleReturnWaybillByIdNotifierProvider
    extends
        $AsyncNotifierProvider<
          SaleReturnWaybillByIdNotifier,
          PurchaseWaybillHeaderDetailsVm?
        > {
  const SaleReturnWaybillByIdNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'saleReturnWaybillByIdProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$saleReturnWaybillByIdNotifierHash();

  @$internal
  @override
  SaleReturnWaybillByIdNotifier create() => SaleReturnWaybillByIdNotifier();
}

String _$saleReturnWaybillByIdNotifierHash() =>
    r'4a69928dd76b8d2c9768a5e722de70923fbb4803';

abstract class _$SaleReturnWaybillByIdNotifier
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

@ProviderFor(SaleReturnWaybillMutationNotifier)
const saleReturnWaybillMutationProvider =
    SaleReturnWaybillMutationNotifierProvider._();

final class SaleReturnWaybillMutationNotifierProvider
    extends $AsyncNotifierProvider<SaleReturnWaybillMutationNotifier, void> {
  const SaleReturnWaybillMutationNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'saleReturnWaybillMutationProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() =>
      _$saleReturnWaybillMutationNotifierHash();

  @$internal
  @override
  SaleReturnWaybillMutationNotifier create() =>
      SaleReturnWaybillMutationNotifier();
}

String _$saleReturnWaybillMutationNotifierHash() =>
    r'ac4349816552d91b2f3a4c9014a4fd8c75d241c9';

abstract class _$SaleReturnWaybillMutationNotifier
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
