// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'brands_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(BrandsNotifier)
@Deprecated('remove it in future')
const brandsProvider = BrandsNotifierFamily._();

@Deprecated('remove it in future')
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

String _$brandsNotifierHash() => r'f10af2857a2583f9d0a74b857fc16ec462df5ed8';

@Deprecated('remove it in future')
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

  @Deprecated('remove it in future')
  BrandsNotifierProvider call(String query) =>
      BrandsNotifierProvider._(argument: query, from: this);

  @override
  String toString() => r'brandsProvider';
}

@Deprecated('remove it in future')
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
