// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'count_entry_warehouse_header_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CountEntryWarehouseHeaderController)
const countEntryWarehouseHeaderControllerProvider =
    CountEntryWarehouseHeaderControllerProvider._();

final class CountEntryWarehouseHeaderControllerProvider
    extends
        $NotifierProvider<
          CountEntryWarehouseHeaderController,
          CountEntryWarehouseHeaderState
        > {
  const CountEntryWarehouseHeaderControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'countEntryWarehouseHeaderControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() =>
      _$countEntryWarehouseHeaderControllerHash();

  @$internal
  @override
  CountEntryWarehouseHeaderController create() =>
      CountEntryWarehouseHeaderController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CountEntryWarehouseHeaderState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CountEntryWarehouseHeaderState>(
        value,
      ),
    );
  }
}

String _$countEntryWarehouseHeaderControllerHash() =>
    r'80bd8106f666d7c78456ff43a55d8025f90b55aa';

abstract class _$CountEntryWarehouseHeaderController
    extends $Notifier<CountEntryWarehouseHeaderState> {
  CountEntryWarehouseHeaderState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref
            as $Ref<
              CountEntryWarehouseHeaderState,
              CountEntryWarehouseHeaderState
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                CountEntryWarehouseHeaderState,
                CountEntryWarehouseHeaderState
              >,
              CountEntryWarehouseHeaderState,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
