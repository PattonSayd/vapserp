// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subgroups_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(SubgroupsNotifier)
const subgroupsProvider = SubgroupsNotifierFamily._();

final class SubgroupsNotifierProvider
    extends
        $AsyncNotifierProvider<
          SubgroupsNotifier,
          PaginatedData<SubgroupCards>
        > {
  const SubgroupsNotifierProvider._({
    required SubgroupsNotifierFamily super.from,
    required (String, {String? filters}) super.argument,
  }) : super(
         retry: null,
         name: r'subgroupsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$subgroupsNotifierHash();

  @override
  String toString() {
    return r'subgroupsProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  SubgroupsNotifier create() => SubgroupsNotifier();

  @override
  bool operator ==(Object other) {
    return other is SubgroupsNotifierProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$subgroupsNotifierHash() => r'3b8f74345724bd4795e63abee376c9d06d5949e3';

final class SubgroupsNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          SubgroupsNotifier,
          AsyncValue<PaginatedData<SubgroupCards>>,
          PaginatedData<SubgroupCards>,
          FutureOr<PaginatedData<SubgroupCards>>,
          (String, {String? filters})
        > {
  const SubgroupsNotifierFamily._()
    : super(
        retry: null,
        name: r'subgroupsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  SubgroupsNotifierProvider call(String query, {String? filters}) =>
      SubgroupsNotifierProvider._(
        argument: (query, filters: filters),
        from: this,
      );

  @override
  String toString() => r'subgroupsProvider';
}

abstract class _$SubgroupsNotifier
    extends $AsyncNotifier<PaginatedData<SubgroupCards>> {
  late final _$args = ref.$arg as (String, {String? filters});
  String get query => _$args.$1;
  String? get filters => _$args.filters;

  FutureOr<PaginatedData<SubgroupCards>> build(String query, {String? filters});
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build(_$args.$1, filters: _$args.filters);
    final ref =
        this.ref
            as $Ref<
              AsyncValue<PaginatedData<SubgroupCards>>,
              PaginatedData<SubgroupCards>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<PaginatedData<SubgroupCards>>,
                PaginatedData<SubgroupCards>
              >,
              AsyncValue<PaginatedData<SubgroupCards>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(SubgroupsMutation)
const subgroupsMutationProvider = SubgroupsMutationProvider._();

final class SubgroupsMutationProvider
    extends $AsyncNotifierProvider<SubgroupsMutation, void> {
  const SubgroupsMutationProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'subgroupsMutationProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$subgroupsMutationHash();

  @$internal
  @override
  SubgroupsMutation create() => SubgroupsMutation();
}

String _$subgroupsMutationHash() => r'8542cb0833747ebfb116a4bad77925362d010546';

abstract class _$SubgroupsMutation extends $AsyncNotifier<void> {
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
