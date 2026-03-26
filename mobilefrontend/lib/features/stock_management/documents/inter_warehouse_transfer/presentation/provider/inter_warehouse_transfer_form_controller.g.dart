// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inter_warehouse_transfer_form_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(InterWarehouseTransferFormController)
const interWarehouseTransferFormControllerProvider =
    InterWarehouseTransferFormControllerProvider._();

final class InterWarehouseTransferFormControllerProvider
    extends
        $NotifierProvider<
          InterWarehouseTransferFormController,
          InterWarehouseTransferFormState
        > {
  const InterWarehouseTransferFormControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'interWarehouseTransferFormControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() =>
      _$interWarehouseTransferFormControllerHash();

  @$internal
  @override
  InterWarehouseTransferFormController create() =>
      InterWarehouseTransferFormController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(InterWarehouseTransferFormState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<InterWarehouseTransferFormState>(
        value,
      ),
    );
  }
}

String _$interWarehouseTransferFormControllerHash() =>
    r'1b542f1ee01d5fa6c1cd47a51aeed18009899921';

abstract class _$InterWarehouseTransferFormController
    extends $Notifier<InterWarehouseTransferFormState> {
  InterWarehouseTransferFormState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref
            as $Ref<
              InterWarehouseTransferFormState,
              InterWarehouseTransferFormState
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                InterWarehouseTransferFormState,
                InterWarehouseTransferFormState
              >,
              InterWarehouseTransferFormState,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
