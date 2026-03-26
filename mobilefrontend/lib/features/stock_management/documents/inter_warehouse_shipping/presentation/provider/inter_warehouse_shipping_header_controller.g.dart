// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inter_warehouse_shipping_header_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(InterWarehouseShippingHeaderController)
const interWarehouseShippingHeaderControllerProvider =
    InterWarehouseShippingHeaderControllerProvider._();

final class InterWarehouseShippingHeaderControllerProvider
    extends
        $NotifierProvider<
          InterWarehouseShippingHeaderController,
          InterWarehouseShippingHeaderState
        > {
  const InterWarehouseShippingHeaderControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'interWarehouseShippingHeaderControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() =>
      _$interWarehouseShippingHeaderControllerHash();

  @$internal
  @override
  InterWarehouseShippingHeaderController create() =>
      InterWarehouseShippingHeaderController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(InterWarehouseShippingHeaderState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<InterWarehouseShippingHeaderState>(
        value,
      ),
    );
  }
}

String _$interWarehouseShippingHeaderControllerHash() =>
    r'dd83be6ab186237aed649a5d92f0f08375486b56';

abstract class _$InterWarehouseShippingHeaderController
    extends $Notifier<InterWarehouseShippingHeaderState> {
  InterWarehouseShippingHeaderState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref
            as $Ref<
              InterWarehouseShippingHeaderState,
              InterWarehouseShippingHeaderState
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                InterWarehouseShippingHeaderState,
                InterWarehouseShippingHeaderState
              >,
              InterWarehouseShippingHeaderState,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
