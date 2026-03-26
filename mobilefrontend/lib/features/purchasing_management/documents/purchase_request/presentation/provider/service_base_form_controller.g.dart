// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'service_base_form_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ServiceBaseFormController)
const serviceBaseFormControllerProvider = ServiceBaseFormControllerProvider._();

final class ServiceBaseFormControllerProvider
    extends $NotifierProvider<ServiceBaseFormController, ServiceBaseFormState> {
  const ServiceBaseFormControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'serviceBaseFormControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$serviceBaseFormControllerHash();

  @$internal
  @override
  ServiceBaseFormController create() => ServiceBaseFormController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ServiceBaseFormState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ServiceBaseFormState>(value),
    );
  }
}

String _$serviceBaseFormControllerHash() =>
    r'2960d52c1a3f1bdf5a381983772b4e5f9718085c';

abstract class _$ServiceBaseFormController
    extends $Notifier<ServiceBaseFormState> {
  ServiceBaseFormState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<ServiceBaseFormState, ServiceBaseFormState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ServiceBaseFormState, ServiceBaseFormState>,
              ServiceBaseFormState,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
