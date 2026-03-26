// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'warehouse_entry_header_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(WarehouseEntryHeaderController)
const warehouseEntryHeaderControllerProvider =
    WarehouseEntryHeaderControllerProvider._();

final class WarehouseEntryHeaderControllerProvider
    extends
        $NotifierProvider<
          WarehouseEntryHeaderController,
          WarehouseEntryHeaderState
        > {
  const WarehouseEntryHeaderControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'warehouseEntryHeaderControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$warehouseEntryHeaderControllerHash();

  @$internal
  @override
  WarehouseEntryHeaderController create() => WarehouseEntryHeaderController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(WarehouseEntryHeaderState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<WarehouseEntryHeaderState>(value),
    );
  }
}

String _$warehouseEntryHeaderControllerHash() =>
    r'074f8495884f189d934f6ce5b7b88f99afd0bd3d';

abstract class _$WarehouseEntryHeaderController
    extends $Notifier<WarehouseEntryHeaderState> {
  WarehouseEntryHeaderState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref as $Ref<WarehouseEntryHeaderState, WarehouseEntryHeaderState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<WarehouseEntryHeaderState, WarehouseEntryHeaderState>,
              WarehouseEntryHeaderState,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
