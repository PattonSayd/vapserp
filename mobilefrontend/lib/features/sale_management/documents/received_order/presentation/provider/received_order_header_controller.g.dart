// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'received_order_header_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ReceivedOrderHeaderController)
const receivedOrderHeaderControllerProvider =
    ReceivedOrderHeaderControllerProvider._();

final class ReceivedOrderHeaderControllerProvider
    extends
        $NotifierProvider<
          ReceivedOrderHeaderController,
          ReceivedOrderHeaderState
        > {
  const ReceivedOrderHeaderControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'receivedOrderHeaderControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$receivedOrderHeaderControllerHash();

  @$internal
  @override
  ReceivedOrderHeaderController create() => ReceivedOrderHeaderController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ReceivedOrderHeaderState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ReceivedOrderHeaderState>(value),
    );
  }
}

String _$receivedOrderHeaderControllerHash() =>
    r'fe234ad939781415dab9c7b58aa58a10b8dd8023';

abstract class _$ReceivedOrderHeaderController
    extends $Notifier<ReceivedOrderHeaderState> {
  ReceivedOrderHeaderState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref as $Ref<ReceivedOrderHeaderState, ReceivedOrderHeaderState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ReceivedOrderHeaderState, ReceivedOrderHeaderState>,
              ReceivedOrderHeaderState,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
