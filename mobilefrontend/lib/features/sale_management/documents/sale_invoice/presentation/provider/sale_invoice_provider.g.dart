// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sale_invoice_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(SaleInvoiceListNotifier)
const saleInvoiceListProvider = SaleInvoiceListNotifierFamily._();

final class SaleInvoiceListNotifierProvider
    extends
        $AsyncNotifierProvider<
          SaleInvoiceListNotifier,
          PaginatedData<SaleInvoiceListItemVm>
        > {
  const SaleInvoiceListNotifierProvider._({
    required SaleInvoiceListNotifierFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'saleInvoiceListProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$saleInvoiceListNotifierHash();

  @override
  String toString() {
    return r'saleInvoiceListProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  SaleInvoiceListNotifier create() => SaleInvoiceListNotifier();

  @override
  bool operator ==(Object other) {
    return other is SaleInvoiceListNotifierProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$saleInvoiceListNotifierHash() =>
    r'dcb8e2f4e8b631d079c396993e02cce968e07e9a';

final class SaleInvoiceListNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          SaleInvoiceListNotifier,
          AsyncValue<PaginatedData<SaleInvoiceListItemVm>>,
          PaginatedData<SaleInvoiceListItemVm>,
          FutureOr<PaginatedData<SaleInvoiceListItemVm>>,
          String
        > {
  const SaleInvoiceListNotifierFamily._()
    : super(
        retry: null,
        name: r'saleInvoiceListProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  SaleInvoiceListNotifierProvider call(String query) =>
      SaleInvoiceListNotifierProvider._(argument: query, from: this);

  @override
  String toString() => r'saleInvoiceListProvider';
}

abstract class _$SaleInvoiceListNotifier
    extends $AsyncNotifier<PaginatedData<SaleInvoiceListItemVm>> {
  late final _$args = ref.$arg as String;
  String get query => _$args;

  FutureOr<PaginatedData<SaleInvoiceListItemVm>> build(String query);
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build(_$args);
    final ref =
        this.ref
            as $Ref<
              AsyncValue<PaginatedData<SaleInvoiceListItemVm>>,
              PaginatedData<SaleInvoiceListItemVm>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<PaginatedData<SaleInvoiceListItemVm>>,
                PaginatedData<SaleInvoiceListItemVm>
              >,
              AsyncValue<PaginatedData<SaleInvoiceListItemVm>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(SaleInvoiceByIdNotifier)
const saleInvoiceByIdProvider = SaleInvoiceByIdNotifierProvider._();

final class SaleInvoiceByIdNotifierProvider
    extends
        $AsyncNotifierProvider<
          SaleInvoiceByIdNotifier,
          SaleInvoiceHeaderDetailsVm?
        > {
  const SaleInvoiceByIdNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'saleInvoiceByIdProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$saleInvoiceByIdNotifierHash();

  @$internal
  @override
  SaleInvoiceByIdNotifier create() => SaleInvoiceByIdNotifier();
}

String _$saleInvoiceByIdNotifierHash() =>
    r'925715f6180386d160664a1f02593c2b65f40d89';

abstract class _$SaleInvoiceByIdNotifier
    extends $AsyncNotifier<SaleInvoiceHeaderDetailsVm?> {
  FutureOr<SaleInvoiceHeaderDetailsVm?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref
            as $Ref<
              AsyncValue<SaleInvoiceHeaderDetailsVm?>,
              SaleInvoiceHeaderDetailsVm?
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<SaleInvoiceHeaderDetailsVm?>,
                SaleInvoiceHeaderDetailsVm?
              >,
              AsyncValue<SaleInvoiceHeaderDetailsVm?>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(SaleInvoiceMutationNotifier)
const saleInvoiceMutationProvider = SaleInvoiceMutationNotifierProvider._();

final class SaleInvoiceMutationNotifierProvider
    extends $AsyncNotifierProvider<SaleInvoiceMutationNotifier, void> {
  const SaleInvoiceMutationNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'saleInvoiceMutationProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$saleInvoiceMutationNotifierHash();

  @$internal
  @override
  SaleInvoiceMutationNotifier create() => SaleInvoiceMutationNotifier();
}

String _$saleInvoiceMutationNotifierHash() =>
    r'd1bf5de27afc1cf99edf1bce54e0f1caf390f64e';

abstract class _$SaleInvoiceMutationNotifier extends $AsyncNotifier<void> {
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
