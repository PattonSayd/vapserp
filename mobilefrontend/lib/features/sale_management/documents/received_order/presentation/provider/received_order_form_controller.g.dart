// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'received_order_form_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ReceivedOrderFormController)
const receivedOrderFormControllerProvider =
    ReceivedOrderFormControllerProvider._();

final class ReceivedOrderFormControllerProvider
    extends
        $NotifierProvider<ReceivedOrderFormController, ReceivedOrderFormState> {
  const ReceivedOrderFormControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'receivedOrderFormControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$receivedOrderFormControllerHash();

  @$internal
  @override
  ReceivedOrderFormController create() => ReceivedOrderFormController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ReceivedOrderFormState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ReceivedOrderFormState>(value),
    );
  }
}

String _$receivedOrderFormControllerHash() =>
    r'9199455efba8e19093a1fb4f177b4a567696c552';

abstract class _$ReceivedOrderFormController
    extends $Notifier<ReceivedOrderFormState> {
  ReceivedOrderFormState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref as $Ref<ReceivedOrderFormState, ReceivedOrderFormState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ReceivedOrderFormState, ReceivedOrderFormState>,
              ReceivedOrderFormState,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
