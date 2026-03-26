// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'consumable_exit_warehouse_form_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ConsumableExitWarehouseFormController)
const consumableExitWarehouseFormControllerProvider =
    ConsumableExitWarehouseFormControllerProvider._();

final class ConsumableExitWarehouseFormControllerProvider
    extends
        $NotifierProvider<
          ConsumableExitWarehouseFormController,
          ConsumableExitWarehouseFormState
        > {
  const ConsumableExitWarehouseFormControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'consumableExitWarehouseFormControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() =>
      _$consumableExitWarehouseFormControllerHash();

  @$internal
  @override
  ConsumableExitWarehouseFormController create() =>
      ConsumableExitWarehouseFormController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ConsumableExitWarehouseFormState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ConsumableExitWarehouseFormState>(
        value,
      ),
    );
  }
}

String _$consumableExitWarehouseFormControllerHash() =>
    r'ae7dfc5bca762e8aba7f5f71faaae3eb21fe0281';

abstract class _$ConsumableExitWarehouseFormController
    extends $Notifier<ConsumableExitWarehouseFormState> {
  ConsumableExitWarehouseFormState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref
            as $Ref<
              ConsumableExitWarehouseFormState,
              ConsumableExitWarehouseFormState
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                ConsumableExitWarehouseFormState,
                ConsumableExitWarehouseFormState
              >,
              ConsumableExitWarehouseFormState,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
