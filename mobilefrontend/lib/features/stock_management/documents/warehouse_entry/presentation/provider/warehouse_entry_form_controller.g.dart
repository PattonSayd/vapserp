// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'warehouse_entry_form_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(WarehouseEntryFormController)
const warehouseEntryFormControllerProvider =
    WarehouseEntryFormControllerProvider._();

final class WarehouseEntryFormControllerProvider
    extends
        $NotifierProvider<
          WarehouseEntryFormController,
          WarehouseEntryFormState
        > {
  const WarehouseEntryFormControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'warehouseEntryFormControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$warehouseEntryFormControllerHash();

  @$internal
  @override
  WarehouseEntryFormController create() => WarehouseEntryFormController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(WarehouseEntryFormState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<WarehouseEntryFormState>(value),
    );
  }
}

String _$warehouseEntryFormControllerHash() =>
    r'd89efbaf01d6577f5ef927a2fadc1b2aad29fd8e';

abstract class _$WarehouseEntryFormController
    extends $Notifier<WarehouseEntryFormState> {
  WarehouseEntryFormState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref as $Ref<WarehouseEntryFormState, WarehouseEntryFormState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<WarehouseEntryFormState, WarehouseEntryFormState>,
              WarehouseEntryFormState,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
