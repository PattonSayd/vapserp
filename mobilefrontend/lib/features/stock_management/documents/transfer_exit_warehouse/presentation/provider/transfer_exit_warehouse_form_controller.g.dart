// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transfer_exit_warehouse_form_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(TransferExitWarehouseFormController)
const transferExitWarehouseFormControllerProvider =
    TransferExitWarehouseFormControllerProvider._();

final class TransferExitWarehouseFormControllerProvider
    extends
        $NotifierProvider<
          TransferExitWarehouseFormController,
          TransferExitWarehouseFormState
        > {
  const TransferExitWarehouseFormControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'transferExitWarehouseFormControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() =>
      _$transferExitWarehouseFormControllerHash();

  @$internal
  @override
  TransferExitWarehouseFormController create() =>
      TransferExitWarehouseFormController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TransferExitWarehouseFormState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TransferExitWarehouseFormState>(
        value,
      ),
    );
  }
}

String _$transferExitWarehouseFormControllerHash() =>
    r'352699aec7061bec30644cb1b00f4b74f7f0c82b';

abstract class _$TransferExitWarehouseFormController
    extends $Notifier<TransferExitWarehouseFormState> {
  TransferExitWarehouseFormState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref
            as $Ref<
              TransferExitWarehouseFormState,
              TransferExitWarehouseFormState
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                TransferExitWarehouseFormState,
                TransferExitWarehouseFormState
              >,
              TransferExitWarehouseFormState,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
