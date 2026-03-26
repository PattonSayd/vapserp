// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'count_entry_warehouse_form_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CountEntryWarehouseFormController)
const countEntryWarehouseFormControllerProvider =
    CountEntryWarehouseFormControllerProvider._();

final class CountEntryWarehouseFormControllerProvider
    extends
        $NotifierProvider<
          CountEntryWarehouseFormController,
          CountEntryWarehouseFormState
        > {
  const CountEntryWarehouseFormControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'countEntryWarehouseFormControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() =>
      _$countEntryWarehouseFormControllerHash();

  @$internal
  @override
  CountEntryWarehouseFormController create() =>
      CountEntryWarehouseFormController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CountEntryWarehouseFormState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CountEntryWarehouseFormState>(value),
    );
  }
}

String _$countEntryWarehouseFormControllerHash() =>
    r'a74d83cdd91545f4f6a37a8825ba271914fb746f';

abstract class _$CountEntryWarehouseFormController
    extends $Notifier<CountEntryWarehouseFormState> {
  CountEntryWarehouseFormState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref
            as $Ref<CountEntryWarehouseFormState, CountEntryWarehouseFormState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                CountEntryWarehouseFormState,
                CountEntryWarehouseFormState
              >,
              CountEntryWarehouseFormState,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
