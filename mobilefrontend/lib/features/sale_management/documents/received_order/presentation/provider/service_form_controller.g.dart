// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'service_form_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ServiceFormController)
const serviceFormControllerProvider = ServiceFormControllerProvider._();

final class ServiceFormControllerProvider
    extends $NotifierProvider<ServiceFormController, ServiceFormState> {
  const ServiceFormControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'serviceFormControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$serviceFormControllerHash();

  @$internal
  @override
  ServiceFormController create() => ServiceFormController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ServiceFormState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ServiceFormState>(value),
    );
  }
}

String _$serviceFormControllerHash() =>
    r'5e4af1494b388a2781f8236db88f77b81c02d869';

abstract class _$ServiceFormController extends $Notifier<ServiceFormState> {
  ServiceFormState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<ServiceFormState, ServiceFormState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ServiceFormState, ServiceFormState>,
              ServiceFormState,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
