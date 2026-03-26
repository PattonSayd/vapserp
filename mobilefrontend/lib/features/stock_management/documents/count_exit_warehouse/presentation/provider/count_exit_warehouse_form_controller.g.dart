// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'count_exit_warehouse_form_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CountExitWarehouseFormController)
const countExitWarehouseFormControllerProvider =
    CountExitWarehouseFormControllerProvider._();

final class CountExitWarehouseFormControllerProvider
    extends
        $NotifierProvider<
          CountExitWarehouseFormController,
          CountExitWarehouseFormState
        > {
  const CountExitWarehouseFormControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'countExitWarehouseFormControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$countExitWarehouseFormControllerHash();

  @$internal
  @override
  CountExitWarehouseFormController create() =>
      CountExitWarehouseFormController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CountExitWarehouseFormState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CountExitWarehouseFormState>(value),
    );
  }
}

String _$countExitWarehouseFormControllerHash() =>
    r'334342673e513921d0528cfff7e46107c6556b79';

abstract class _$CountExitWarehouseFormController
    extends $Notifier<CountExitWarehouseFormState> {
  CountExitWarehouseFormState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref
            as $Ref<CountExitWarehouseFormState, CountExitWarehouseFormState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                CountExitWarehouseFormState,
                CountExitWarehouseFormState
              >,
              CountExitWarehouseFormState,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
