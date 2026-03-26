// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transfer_exit_warehouse_header_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(TransferExitWarehouseHeaderController)
const transferExitWarehouseHeaderControllerProvider =
    TransferExitWarehouseHeaderControllerProvider._();

final class TransferExitWarehouseHeaderControllerProvider
    extends
        $NotifierProvider<
          TransferExitWarehouseHeaderController,
          TransferExitWarehouseHeaderState
        > {
  const TransferExitWarehouseHeaderControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'transferExitWarehouseHeaderControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() =>
      _$transferExitWarehouseHeaderControllerHash();

  @$internal
  @override
  TransferExitWarehouseHeaderController create() =>
      TransferExitWarehouseHeaderController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TransferExitWarehouseHeaderState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TransferExitWarehouseHeaderState>(
        value,
      ),
    );
  }
}

String _$transferExitWarehouseHeaderControllerHash() =>
    r'ad1eb47bb1dddca636822ae6aa519a8ee4839930';

abstract class _$TransferExitWarehouseHeaderController
    extends $Notifier<TransferExitWarehouseHeaderState> {
  TransferExitWarehouseHeaderState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref
            as $Ref<
              TransferExitWarehouseHeaderState,
              TransferExitWarehouseHeaderState
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                TransferExitWarehouseHeaderState,
                TransferExitWarehouseHeaderState
              >,
              TransferExitWarehouseHeaderState,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
