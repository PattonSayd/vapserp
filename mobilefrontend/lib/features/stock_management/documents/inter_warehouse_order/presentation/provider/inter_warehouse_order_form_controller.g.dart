// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inter_warehouse_order_form_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(InterWarehouseOrderFormController)
const interWarehouseOrderFormControllerProvider =
    InterWarehouseOrderFormControllerProvider._();

final class InterWarehouseOrderFormControllerProvider
    extends
        $NotifierProvider<
          InterWarehouseOrderFormController,
          InterWarehouseOrderFormState
        > {
  const InterWarehouseOrderFormControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'interWarehouseOrderFormControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() =>
      _$interWarehouseOrderFormControllerHash();

  @$internal
  @override
  InterWarehouseOrderFormController create() =>
      InterWarehouseOrderFormController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(InterWarehouseOrderFormState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<InterWarehouseOrderFormState>(value),
    );
  }
}

String _$interWarehouseOrderFormControllerHash() =>
    r'b558539f47eaf1c9bb6d89426f0c2d48f452e260';

abstract class _$InterWarehouseOrderFormController
    extends $Notifier<InterWarehouseOrderFormState> {
  InterWarehouseOrderFormState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref
            as $Ref<InterWarehouseOrderFormState, InterWarehouseOrderFormState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                InterWarehouseOrderFormState,
                InterWarehouseOrderFormState
              >,
              InterWarehouseOrderFormState,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
