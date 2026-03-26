// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'count_exit_warehouse_header_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CountExitWarehouseHeaderController)
const countExitWarehouseHeaderControllerProvider =
    CountExitWarehouseHeaderControllerProvider._();

final class CountExitWarehouseHeaderControllerProvider
    extends
        $NotifierProvider<
          CountExitWarehouseHeaderController,
          CountExitWarehouseHeaderState
        > {
  const CountExitWarehouseHeaderControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'countExitWarehouseHeaderControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() =>
      _$countExitWarehouseHeaderControllerHash();

  @$internal
  @override
  CountExitWarehouseHeaderController create() =>
      CountExitWarehouseHeaderController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CountExitWarehouseHeaderState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CountExitWarehouseHeaderState>(
        value,
      ),
    );
  }
}

String _$countExitWarehouseHeaderControllerHash() =>
    r'b1a45d2b570b651bb2969b39c4d1ef3ceed67361';

abstract class _$CountExitWarehouseHeaderController
    extends $Notifier<CountExitWarehouseHeaderState> {
  CountExitWarehouseHeaderState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref
            as $Ref<
              CountExitWarehouseHeaderState,
              CountExitWarehouseHeaderState
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                CountExitWarehouseHeaderState,
                CountExitWarehouseHeaderState
              >,
              CountExitWarehouseHeaderState,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
