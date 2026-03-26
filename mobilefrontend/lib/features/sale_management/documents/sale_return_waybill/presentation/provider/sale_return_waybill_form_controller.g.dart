// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sale_return_waybill_form_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(SaleReturnWaybillFormController)
const saleReturnWaybillFormControllerProvider =
    SaleReturnWaybillFormControllerProvider._();

final class SaleReturnWaybillFormControllerProvider
    extends
        $NotifierProvider<
          SaleReturnWaybillFormController,
          SaleReturnWaybillFormState
        > {
  const SaleReturnWaybillFormControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'saleReturnWaybillFormControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$saleReturnWaybillFormControllerHash();

  @$internal
  @override
  SaleReturnWaybillFormController create() => SaleReturnWaybillFormController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SaleReturnWaybillFormState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SaleReturnWaybillFormState>(value),
    );
  }
}

String _$saleReturnWaybillFormControllerHash() =>
    r'6f0b4a06be2961e2c4477a3dd46093add7a3af74';

abstract class _$SaleReturnWaybillFormController
    extends $Notifier<SaleReturnWaybillFormState> {
  SaleReturnWaybillFormState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref
            as $Ref<SaleReturnWaybillFormState, SaleReturnWaybillFormState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                SaleReturnWaybillFormState,
                SaleReturnWaybillFormState
              >,
              SaleReturnWaybillFormState,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
