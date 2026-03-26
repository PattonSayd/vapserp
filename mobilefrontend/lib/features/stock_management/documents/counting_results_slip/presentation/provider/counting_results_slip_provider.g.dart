// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'counting_results_slip_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CountingResultsSlipListNotifier)
const countingResultsSlipListProvider =
    CountingResultsSlipListNotifierFamily._();

final class CountingResultsSlipListNotifierProvider
    extends
        $AsyncNotifierProvider<
          CountingResultsSlipListNotifier,
          PaginatedData<CountingResultsSlipHeaderDetailsVm>
        > {
  const CountingResultsSlipListNotifierProvider._({
    required CountingResultsSlipListNotifierFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'countingResultsSlipListProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$countingResultsSlipListNotifierHash();

  @override
  String toString() {
    return r'countingResultsSlipListProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  CountingResultsSlipListNotifier create() => CountingResultsSlipListNotifier();

  @override
  bool operator ==(Object other) {
    return other is CountingResultsSlipListNotifierProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$countingResultsSlipListNotifierHash() =>
    r'be881754787277fb2a60f25439284cacc1c864f8';

final class CountingResultsSlipListNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          CountingResultsSlipListNotifier,
          AsyncValue<PaginatedData<CountingResultsSlipHeaderDetailsVm>>,
          PaginatedData<CountingResultsSlipHeaderDetailsVm>,
          FutureOr<PaginatedData<CountingResultsSlipHeaderDetailsVm>>,
          String
        > {
  const CountingResultsSlipListNotifierFamily._()
    : super(
        retry: null,
        name: r'countingResultsSlipListProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  CountingResultsSlipListNotifierProvider call(String query) =>
      CountingResultsSlipListNotifierProvider._(argument: query, from: this);

  @override
  String toString() => r'countingResultsSlipListProvider';
}

abstract class _$CountingResultsSlipListNotifier
    extends $AsyncNotifier<PaginatedData<CountingResultsSlipHeaderDetailsVm>> {
  late final _$args = ref.$arg as String;
  String get query => _$args;

  FutureOr<PaginatedData<CountingResultsSlipHeaderDetailsVm>> build(
    String query,
  );
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build(_$args);
    final ref =
        this.ref
            as $Ref<
              AsyncValue<PaginatedData<CountingResultsSlipHeaderDetailsVm>>,
              PaginatedData<CountingResultsSlipHeaderDetailsVm>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<PaginatedData<CountingResultsSlipHeaderDetailsVm>>,
                PaginatedData<CountingResultsSlipHeaderDetailsVm>
              >,
              AsyncValue<PaginatedData<CountingResultsSlipHeaderDetailsVm>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(CountingResultsSlipByIdNotifier)
const countingResultsSlipByIdProvider =
    CountingResultsSlipByIdNotifierProvider._();

final class CountingResultsSlipByIdNotifierProvider
    extends
        $AsyncNotifierProvider<
          CountingResultsSlipByIdNotifier,
          CountingResultsSlipHeaderDetailsVm?
        > {
  const CountingResultsSlipByIdNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'countingResultsSlipByIdProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$countingResultsSlipByIdNotifierHash();

  @$internal
  @override
  CountingResultsSlipByIdNotifier create() => CountingResultsSlipByIdNotifier();
}

String _$countingResultsSlipByIdNotifierHash() =>
    r'6f51c8c4e0fa5514d9cfc5020bf565591122b2bc';

abstract class _$CountingResultsSlipByIdNotifier
    extends $AsyncNotifier<CountingResultsSlipHeaderDetailsVm?> {
  FutureOr<CountingResultsSlipHeaderDetailsVm?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref
            as $Ref<
              AsyncValue<CountingResultsSlipHeaderDetailsVm?>,
              CountingResultsSlipHeaderDetailsVm?
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<CountingResultsSlipHeaderDetailsVm?>,
                CountingResultsSlipHeaderDetailsVm?
              >,
              AsyncValue<CountingResultsSlipHeaderDetailsVm?>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(CountingResultsSlipMutationNotifier)
const countingResultsSlipMutationProvider =
    CountingResultsSlipMutationNotifierProvider._();

final class CountingResultsSlipMutationNotifierProvider
    extends $AsyncNotifierProvider<CountingResultsSlipMutationNotifier, void> {
  const CountingResultsSlipMutationNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'countingResultsSlipMutationProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() =>
      _$countingResultsSlipMutationNotifierHash();

  @$internal
  @override
  CountingResultsSlipMutationNotifier create() =>
      CountingResultsSlipMutationNotifier();
}

String _$countingResultsSlipMutationNotifierHash() =>
    r'e05214e17b36d951f869ea537f2a4a2a5f0b4936';

abstract class _$CountingResultsSlipMutationNotifier
    extends $AsyncNotifier<void> {
  FutureOr<void> build();
  @$mustCallSuper
  @override
  void runBuild() {
    build();
    final ref = this.ref as $Ref<AsyncValue<void>, void>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<void>, void>,
              AsyncValue<void>,
              Object?,
              Object?
            >;
    element.handleValue(ref, null);
  }
}
