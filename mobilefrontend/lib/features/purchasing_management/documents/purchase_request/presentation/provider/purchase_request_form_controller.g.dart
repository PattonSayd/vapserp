// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'purchase_request_form_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(PurchaseRequestFormController)
const purchaseRequestFormControllerProvider =
    PurchaseRequestFormControllerProvider._();

final class PurchaseRequestFormControllerProvider
    extends
        $NotifierProvider<
          PurchaseRequestFormController,
          PurchaseRequestFormState
        > {
  const PurchaseRequestFormControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'purchaseRequestFormControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$purchaseRequestFormControllerHash();

  @$internal
  @override
  PurchaseRequestFormController create() => PurchaseRequestFormController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PurchaseRequestFormState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PurchaseRequestFormState>(value),
    );
  }
}

String _$purchaseRequestFormControllerHash() =>
    r'41f5213329d14e22de86d1dcd441ccb0927664bd';

abstract class _$PurchaseRequestFormController
    extends $Notifier<PurchaseRequestFormState> {
  PurchaseRequestFormState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref as $Ref<PurchaseRequestFormState, PurchaseRequestFormState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<PurchaseRequestFormState, PurchaseRequestFormState>,
              PurchaseRequestFormState,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
