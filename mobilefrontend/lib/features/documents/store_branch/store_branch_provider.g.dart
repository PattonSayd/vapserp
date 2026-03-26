// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'store_branch_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(StoreBranchNotifier)
const storeBranchProvider = StoreBranchNotifierFamily._();

final class StoreBranchNotifierProvider
    extends
        $AsyncNotifierProvider<
          StoreBranchNotifier,
          PaginatedData<StoreBranch>
        > {
  const StoreBranchNotifierProvider._({
    required StoreBranchNotifierFamily super.from,
    required (String, String?) super.argument,
  }) : super(
         retry: null,
         name: r'storeBranchProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$storeBranchNotifierHash();

  @override
  String toString() {
    return r'storeBranchProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  StoreBranchNotifier create() => StoreBranchNotifier();

  @override
  bool operator ==(Object other) {
    return other is StoreBranchNotifierProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$storeBranchNotifierHash() =>
    r'05a1dc932bae346947141b2452ebda7d43e396ee';

final class StoreBranchNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          StoreBranchNotifier,
          AsyncValue<PaginatedData<StoreBranch>>,
          PaginatedData<StoreBranch>,
          FutureOr<PaginatedData<StoreBranch>>,
          (String, String?)
        > {
  const StoreBranchNotifierFamily._()
    : super(
        retry: null,
        name: r'storeBranchProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  StoreBranchNotifierProvider call(String query, String? byCustomerId) =>
      StoreBranchNotifierProvider._(
        argument: (query, byCustomerId),
        from: this,
      );

  @override
  String toString() => r'storeBranchProvider';
}

abstract class _$StoreBranchNotifier
    extends $AsyncNotifier<PaginatedData<StoreBranch>> {
  late final _$args = ref.$arg as (String, String?);
  String get query => _$args.$1;
  String? get byCustomerId => _$args.$2;

  FutureOr<PaginatedData<StoreBranch>> build(
    String query,
    String? byCustomerId,
  );
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build(_$args.$1, _$args.$2);
    final ref =
        this.ref
            as $Ref<
              AsyncValue<PaginatedData<StoreBranch>>,
              PaginatedData<StoreBranch>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<PaginatedData<StoreBranch>>,
                PaginatedData<StoreBranch>
              >,
              AsyncValue<PaginatedData<StoreBranch>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
