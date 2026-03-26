// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'given_order_header_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(GivenOrderHeaderController)
const givenOrderHeaderControllerProvider =
    GivenOrderHeaderControllerProvider._();

final class GivenOrderHeaderControllerProvider
    extends
        $NotifierProvider<GivenOrderHeaderController, GivenOrderHeaderState> {
  const GivenOrderHeaderControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'givenOrderHeaderControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$givenOrderHeaderControllerHash();

  @$internal
  @override
  GivenOrderHeaderController create() => GivenOrderHeaderController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GivenOrderHeaderState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GivenOrderHeaderState>(value),
    );
  }
}

String _$givenOrderHeaderControllerHash() =>
    r'e04ac423b5579e351ee08f2d57bf689875472d20';

abstract class _$GivenOrderHeaderController
    extends $Notifier<GivenOrderHeaderState> {
  GivenOrderHeaderState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<GivenOrderHeaderState, GivenOrderHeaderState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<GivenOrderHeaderState, GivenOrderHeaderState>,
              GivenOrderHeaderState,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
