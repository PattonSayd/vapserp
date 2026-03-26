// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'brand_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(BrandsNotifier)
const brandsProvider = BrandsNotifierFamily._();

final class BrandsNotifierProvider
    extends $AsyncNotifierProvider<BrandsNotifier, PaginatedData<NameRef>> {
  const BrandsNotifierProvider._({
    required BrandsNotifierFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'brandsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$brandsNotifierHash();

  @override
  String toString() {
    return r'brandsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  BrandsNotifier create() => BrandsNotifier();

  @override
  bool operator ==(Object other) {
    return other is BrandsNotifierProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$brandsNotifierHash() => r'26c4871da018905d70f729630142b6325057e02d';

final class BrandsNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          BrandsNotifier,
          AsyncValue<PaginatedData<NameRef>>,
          PaginatedData<NameRef>,
          FutureOr<PaginatedData<NameRef>>,
          String
        > {
  const BrandsNotifierFamily._()
    : super(
        retry: null,
        name: r'brandsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  BrandsNotifierProvider call(String query) =>
      BrandsNotifierProvider._(argument: query, from: this);

  @override
  String toString() => r'brandsProvider';
}

abstract class _$BrandsNotifier extends $AsyncNotifier<PaginatedData<NameRef>> {
  late final _$args = ref.$arg as String;
  String get query => _$args;

  FutureOr<PaginatedData<NameRef>> build(String query);
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build(_$args);
    final ref =
        this.ref
            as $Ref<AsyncValue<PaginatedData<NameRef>>, PaginatedData<NameRef>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<PaginatedData<NameRef>>,
                PaginatedData<NameRef>
              >,
              AsyncValue<PaginatedData<NameRef>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(BrandsMutation)
const brandsMutationProvider = BrandsMutationProvider._();

final class BrandsMutationProvider
    extends $AsyncNotifierProvider<BrandsMutation, void> {
  const BrandsMutationProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'brandsMutationProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$brandsMutationHash();

  @$internal
  @override
  BrandsMutation create() => BrandsMutation();
}

String _$brandsMutationHash() => r'b2656ba1d67c0e71e79b799c58ae8421567990ba';

abstract class _$BrandsMutation extends $AsyncNotifier<void> {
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
