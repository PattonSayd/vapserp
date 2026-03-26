// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sale_invoice_header_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(SaleInvoiceHeaderController)
const saleInvoiceHeaderControllerProvider =
    SaleInvoiceHeaderControllerProvider._();

final class SaleInvoiceHeaderControllerProvider
    extends
        $NotifierProvider<SaleInvoiceHeaderController, SaleInvoiceHeaderState> {
  const SaleInvoiceHeaderControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'saleInvoiceHeaderControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$saleInvoiceHeaderControllerHash();

  @$internal
  @override
  SaleInvoiceHeaderController create() => SaleInvoiceHeaderController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SaleInvoiceHeaderState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SaleInvoiceHeaderState>(value),
    );
  }
}

String _$saleInvoiceHeaderControllerHash() =>
    r'7b80d7ab2eccbd64c2f73d861cf115153d5978e3';

abstract class _$SaleInvoiceHeaderController
    extends $Notifier<SaleInvoiceHeaderState> {
  SaleInvoiceHeaderState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref as $Ref<SaleInvoiceHeaderState, SaleInvoiceHeaderState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<SaleInvoiceHeaderState, SaleInvoiceHeaderState>,
              SaleInvoiceHeaderState,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
