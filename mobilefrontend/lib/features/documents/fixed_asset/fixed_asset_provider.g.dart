// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fixed_asset_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(FixedAssetNotifier)
const fixedAssetProvider = FixedAssetNotifierFamily._();

final class FixedAssetNotifierProvider
    extends
        $AsyncNotifierProvider<
          FixedAssetNotifier,
          PaginatedData<FixedAssetVm>
        > {
  const FixedAssetNotifierProvider._({
    required FixedAssetNotifierFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'fixedAssetProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$fixedAssetNotifierHash();

  @override
  String toString() {
    return r'fixedAssetProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  FixedAssetNotifier create() => FixedAssetNotifier();

  @override
  bool operator ==(Object other) {
    return other is FixedAssetNotifierProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$fixedAssetNotifierHash() =>
    r'085c9a25c928cc222254beabbed2a45f60c09811';

final class FixedAssetNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          FixedAssetNotifier,
          AsyncValue<PaginatedData<FixedAssetVm>>,
          PaginatedData<FixedAssetVm>,
          FutureOr<PaginatedData<FixedAssetVm>>,
          String
        > {
  const FixedAssetNotifierFamily._()
    : super(
        retry: null,
        name: r'fixedAssetProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  FixedAssetNotifierProvider call(String query) =>
      FixedAssetNotifierProvider._(argument: query, from: this);

  @override
  String toString() => r'fixedAssetProvider';
}

abstract class _$FixedAssetNotifier
    extends $AsyncNotifier<PaginatedData<FixedAssetVm>> {
  late final _$args = ref.$arg as String;
  String get query => _$args;

  FutureOr<PaginatedData<FixedAssetVm>> build(String query);
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build(_$args);
    final ref =
        this.ref
            as $Ref<
              AsyncValue<PaginatedData<FixedAssetVm>>,
              PaginatedData<FixedAssetVm>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<PaginatedData<FixedAssetVm>>,
                PaginatedData<FixedAssetVm>
              >,
              AsyncValue<PaginatedData<FixedAssetVm>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
