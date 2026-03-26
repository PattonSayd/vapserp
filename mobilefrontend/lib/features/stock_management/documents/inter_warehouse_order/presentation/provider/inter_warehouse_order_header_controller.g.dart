// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inter_warehouse_order_header_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(InterWarehouseOrderHeaderController)
const interWarehouseOrderHeaderControllerProvider =
    InterWarehouseOrderHeaderControllerProvider._();

final class InterWarehouseOrderHeaderControllerProvider
    extends
        $NotifierProvider<
          InterWarehouseOrderHeaderController,
          InterWarehouseOrderHeaderState
        > {
  const InterWarehouseOrderHeaderControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'interWarehouseOrderHeaderControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() =>
      _$interWarehouseOrderHeaderControllerHash();

  @$internal
  @override
  InterWarehouseOrderHeaderController create() =>
      InterWarehouseOrderHeaderController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(InterWarehouseOrderHeaderState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<InterWarehouseOrderHeaderState>(
        value,
      ),
    );
  }
}

String _$interWarehouseOrderHeaderControllerHash() =>
    r'b63005ac886534f9431eaf1c364965f679573475';

abstract class _$InterWarehouseOrderHeaderController
    extends $Notifier<InterWarehouseOrderHeaderState> {
  InterWarehouseOrderHeaderState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref
            as $Ref<
              InterWarehouseOrderHeaderState,
              InterWarehouseOrderHeaderState
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                InterWarehouseOrderHeaderState,
                InterWarehouseOrderHeaderState
              >,
              InterWarehouseOrderHeaderState,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
