// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inter_warehouse_transfer_header_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(InterWarehouseTransferHeaderController)
const interWarehouseTransferHeaderControllerProvider =
    InterWarehouseTransferHeaderControllerProvider._();

final class InterWarehouseTransferHeaderControllerProvider
    extends
        $NotifierProvider<
          InterWarehouseTransferHeaderController,
          InterWarehouseTransferHeaderState
        > {
  const InterWarehouseTransferHeaderControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'interWarehouseTransferHeaderControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() =>
      _$interWarehouseTransferHeaderControllerHash();

  @$internal
  @override
  InterWarehouseTransferHeaderController create() =>
      InterWarehouseTransferHeaderController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(InterWarehouseTransferHeaderState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<InterWarehouseTransferHeaderState>(
        value,
      ),
    );
  }
}

String _$interWarehouseTransferHeaderControllerHash() =>
    r'30cfc8fec13b98560cecdad7a35e3a0baf008a61';

abstract class _$InterWarehouseTransferHeaderController
    extends $Notifier<InterWarehouseTransferHeaderState> {
  InterWarehouseTransferHeaderState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref
            as $Ref<
              InterWarehouseTransferHeaderState,
              InterWarehouseTransferHeaderState
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                InterWarehouseTransferHeaderState,
                InterWarehouseTransferHeaderState
              >,
              InterWarehouseTransferHeaderState,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
