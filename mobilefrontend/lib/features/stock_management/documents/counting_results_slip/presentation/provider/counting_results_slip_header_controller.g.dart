// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'counting_results_slip_header_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CountingResultsSlipHeaderController)
const countingResultsSlipHeaderControllerProvider =
    CountingResultsSlipHeaderControllerProvider._();

final class CountingResultsSlipHeaderControllerProvider
    extends
        $NotifierProvider<
          CountingResultsSlipHeaderController,
          CountingResultsSlipHeaderState
        > {
  const CountingResultsSlipHeaderControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'countingResultsSlipHeaderControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() =>
      _$countingResultsSlipHeaderControllerHash();

  @$internal
  @override
  CountingResultsSlipHeaderController create() =>
      CountingResultsSlipHeaderController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CountingResultsSlipHeaderState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CountingResultsSlipHeaderState>(
        value,
      ),
    );
  }
}

String _$countingResultsSlipHeaderControllerHash() =>
    r'122b9668ca6487b9345fa4ecef3c25bf41085f87';

abstract class _$CountingResultsSlipHeaderController
    extends $Notifier<CountingResultsSlipHeaderState> {
  CountingResultsSlipHeaderState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref
            as $Ref<
              CountingResultsSlipHeaderState,
              CountingResultsSlipHeaderState
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                CountingResultsSlipHeaderState,
                CountingResultsSlipHeaderState
              >,
              CountingResultsSlipHeaderState,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
