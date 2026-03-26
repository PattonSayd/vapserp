// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'counting_results_slip_form_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CountingResultsSlipFormController)
const countingResultsSlipFormControllerProvider =
    CountingResultsSlipFormControllerProvider._();

final class CountingResultsSlipFormControllerProvider
    extends
        $NotifierProvider<
          CountingResultsSlipFormController,
          CountingResultsSlipFormState
        > {
  const CountingResultsSlipFormControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'countingResultsSlipFormControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() =>
      _$countingResultsSlipFormControllerHash();

  @$internal
  @override
  CountingResultsSlipFormController create() =>
      CountingResultsSlipFormController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CountingResultsSlipFormState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CountingResultsSlipFormState>(value),
    );
  }
}

String _$countingResultsSlipFormControllerHash() =>
    r'ec9761855e2682b1b1b6a7a4830181734ed3c1ab';

abstract class _$CountingResultsSlipFormController
    extends $Notifier<CountingResultsSlipFormState> {
  CountingResultsSlipFormState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref
            as $Ref<CountingResultsSlipFormState, CountingResultsSlipFormState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                CountingResultsSlipFormState,
                CountingResultsSlipFormState
              >,
              CountingResultsSlipFormState,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
