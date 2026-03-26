// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sale_waybill_form_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(SaleWaybillFormController)
const saleWaybillFormControllerProvider = SaleWaybillFormControllerProvider._();

final class SaleWaybillFormControllerProvider
    extends $NotifierProvider<SaleWaybillFormController, SaleWaybillFormState> {
  const SaleWaybillFormControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'saleWaybillFormControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$saleWaybillFormControllerHash();

  @$internal
  @override
  SaleWaybillFormController create() => SaleWaybillFormController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SaleWaybillFormState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SaleWaybillFormState>(value),
    );
  }
}

String _$saleWaybillFormControllerHash() =>
    r'17f4ec4c2ef9e0fd63a8232513f46a2ace06f035';

abstract class _$SaleWaybillFormController
    extends $Notifier<SaleWaybillFormState> {
  SaleWaybillFormState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<SaleWaybillFormState, SaleWaybillFormState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<SaleWaybillFormState, SaleWaybillFormState>,
              SaleWaybillFormState,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
