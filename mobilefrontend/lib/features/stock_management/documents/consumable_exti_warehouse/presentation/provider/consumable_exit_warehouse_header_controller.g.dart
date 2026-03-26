// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'consumable_exit_warehouse_header_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ConsumableExitWarehouseHeaderController)
const consumableExitWarehouseHeaderControllerProvider =
    ConsumableExitWarehouseHeaderControllerProvider._();

final class ConsumableExitWarehouseHeaderControllerProvider
    extends
        $NotifierProvider<
          ConsumableExitWarehouseHeaderController,
          ConsumableExitWarehouseHeaderState
        > {
  const ConsumableExitWarehouseHeaderControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'consumableExitWarehouseHeaderControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() =>
      _$consumableExitWarehouseHeaderControllerHash();

  @$internal
  @override
  ConsumableExitWarehouseHeaderController create() =>
      ConsumableExitWarehouseHeaderController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ConsumableExitWarehouseHeaderState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ConsumableExitWarehouseHeaderState>(
        value,
      ),
    );
  }
}

String _$consumableExitWarehouseHeaderControllerHash() =>
    r'2c815604df6b6b6c1a5207dd87f9c04ed73db2e1';

abstract class _$ConsumableExitWarehouseHeaderController
    extends $Notifier<ConsumableExitWarehouseHeaderState> {
  ConsumableExitWarehouseHeaderState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref
            as $Ref<
              ConsumableExitWarehouseHeaderState,
              ConsumableExitWarehouseHeaderState
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                ConsumableExitWarehouseHeaderState,
                ConsumableExitWarehouseHeaderState
              >,
              ConsumableExitWarehouseHeaderState,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
