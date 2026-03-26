// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'batch_number_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(BatchNumberNotifier)
const batchNumberProvider = BatchNumberNotifierFamily._();

final class BatchNumberNotifierProvider
    extends
        $AsyncNotifierProvider<
          BatchNumberNotifier,
          PaginatedData<BatchNumber>
        > {
  const BatchNumberNotifierProvider._({
    required BatchNumberNotifierFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'batchNumberProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$batchNumberNotifierHash();

  @override
  String toString() {
    return r'batchNumberProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  BatchNumberNotifier create() => BatchNumberNotifier();

  @override
  bool operator ==(Object other) {
    return other is BatchNumberNotifierProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$batchNumberNotifierHash() =>
    r'4e1a1c96d99f79d932fe854909ef9ec4591af958';

final class BatchNumberNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          BatchNumberNotifier,
          AsyncValue<PaginatedData<BatchNumber>>,
          PaginatedData<BatchNumber>,
          FutureOr<PaginatedData<BatchNumber>>,
          String
        > {
  const BatchNumberNotifierFamily._()
    : super(
        retry: null,
        name: r'batchNumberProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  BatchNumberNotifierProvider call(String query) =>
      BatchNumberNotifierProvider._(argument: query, from: this);

  @override
  String toString() => r'batchNumberProvider';
}

abstract class _$BatchNumberNotifier
    extends $AsyncNotifier<PaginatedData<BatchNumber>> {
  late final _$args = ref.$arg as String;
  String get query => _$args;

  FutureOr<PaginatedData<BatchNumber>> build(String query);
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build(_$args);
    final ref =
        this.ref
            as $Ref<
              AsyncValue<PaginatedData<BatchNumber>>,
              PaginatedData<BatchNumber>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<PaginatedData<BatchNumber>>,
                PaginatedData<BatchNumber>
              >,
              AsyncValue<PaginatedData<BatchNumber>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
