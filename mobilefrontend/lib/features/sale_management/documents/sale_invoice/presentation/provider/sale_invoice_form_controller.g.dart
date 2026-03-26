// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sale_invoice_form_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(SaleInvoiceFormController)
const saleInvoiceFormControllerProvider = SaleInvoiceFormControllerProvider._();

final class SaleInvoiceFormControllerProvider
    extends $NotifierProvider<SaleInvoiceFormController, SaleInvoiceFormState> {
  const SaleInvoiceFormControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'saleInvoiceFormControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$saleInvoiceFormControllerHash();

  @$internal
  @override
  SaleInvoiceFormController create() => SaleInvoiceFormController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SaleInvoiceFormState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SaleInvoiceFormState>(value),
    );
  }
}

String _$saleInvoiceFormControllerHash() =>
    r'3185f4b1b78be6f612072f43d1c93174cf0d5b7f';

abstract class _$SaleInvoiceFormController
    extends $Notifier<SaleInvoiceFormState> {
  SaleInvoiceFormState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<SaleInvoiceFormState, SaleInvoiceFormState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<SaleInvoiceFormState, SaleInvoiceFormState>,
              SaleInvoiceFormState,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
