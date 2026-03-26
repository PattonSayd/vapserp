// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'given_order_form_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(GivenOrderFormController)
const givenOrderFormControllerProvider = GivenOrderFormControllerProvider._();

final class GivenOrderFormControllerProvider
    extends $NotifierProvider<GivenOrderFormController, GivenOrderFormState> {
  const GivenOrderFormControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'givenOrderFormControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$givenOrderFormControllerHash();

  @$internal
  @override
  GivenOrderFormController create() => GivenOrderFormController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GivenOrderFormState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GivenOrderFormState>(value),
    );
  }
}

String _$givenOrderFormControllerHash() =>
    r'3ac9660d28f4ffe4922ac9aedb73b0202e6d70a5';

abstract class _$GivenOrderFormController
    extends $Notifier<GivenOrderFormState> {
  GivenOrderFormState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<GivenOrderFormState, GivenOrderFormState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<GivenOrderFormState, GivenOrderFormState>,
              GivenOrderFormState,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
