// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inter_warehouse_shipping_form_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(InterWarehouseShippingFormController)
const interWarehouseShippingFormControllerProvider =
    InterWarehouseShippingFormControllerProvider._();

final class InterWarehouseShippingFormControllerProvider
    extends
        $NotifierProvider<
          InterWarehouseShippingFormController,
          InterWarehouseShippingFormState
        > {
  const InterWarehouseShippingFormControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'interWarehouseShippingFormControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() =>
      _$interWarehouseShippingFormControllerHash();

  @$internal
  @override
  InterWarehouseShippingFormController create() =>
      InterWarehouseShippingFormController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(InterWarehouseShippingFormState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<InterWarehouseShippingFormState>(
        value,
      ),
    );
  }
}

String _$interWarehouseShippingFormControllerHash() =>
    r'c1db27333a6f2208b7a1928290ecd9f80a63cbde';

abstract class _$InterWarehouseShippingFormController
    extends $Notifier<InterWarehouseShippingFormState> {
  InterWarehouseShippingFormState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref
            as $Ref<
              InterWarehouseShippingFormState,
              InterWarehouseShippingFormState
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                InterWarehouseShippingFormState,
                InterWarehouseShippingFormState
              >,
              InterWarehouseShippingFormState,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
