// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shelves_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(getShelves)
const getShelvesProvider = GetShelvesFamily._();

final class GetShelvesProvider
    extends
        $FunctionalProvider<
          AsyncValue<PaginatedData<Shelf>>,
          PaginatedData<Shelf>,
          FutureOr<PaginatedData<Shelf>>
        >
    with
        $FutureModifier<PaginatedData<Shelf>>,
        $FutureProvider<PaginatedData<Shelf>> {
  const GetShelvesProvider._({
    required GetShelvesFamily super.from,
    required QueryPageArgs super.argument,
  }) : super(
         retry: null,
         name: r'getShelvesProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$getShelvesHash();

  @override
  String toString() {
    return r'getShelvesProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<PaginatedData<Shelf>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<PaginatedData<Shelf>> create(Ref ref) {
    final argument = this.argument as QueryPageArgs;
    return getShelves(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is GetShelvesProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$getShelvesHash() => r'ad4f01d4f7c93f5391d65c2a7e07625d21384e2b';

final class GetShelvesFamily extends $Family
    with
        $FunctionalFamilyOverride<
          FutureOr<PaginatedData<Shelf>>,
          QueryPageArgs
        > {
  const GetShelvesFamily._()
    : super(
        retry: null,
        name: r'getShelvesProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  GetShelvesProvider call(QueryPageArgs args) =>
      GetShelvesProvider._(argument: args, from: this);

  @override
  String toString() => r'getShelvesProvider';
}

@ProviderFor(GetShelfById)
const getShelfByIdProvider = GetShelfByIdProvider._();

final class GetShelfByIdProvider
    extends $AsyncNotifierProvider<GetShelfById, ShelfDto?> {
  const GetShelfByIdProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getShelfByIdProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getShelfByIdHash();

  @$internal
  @override
  GetShelfById create() => GetShelfById();
}

String _$getShelfByIdHash() => r'c1a28419f82dbafb83710a7c56fee8c86688ac56';

abstract class _$GetShelfById extends $AsyncNotifier<ShelfDto?> {
  FutureOr<ShelfDto?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<AsyncValue<ShelfDto?>, ShelfDto?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<ShelfDto?>, ShelfDto?>,
              AsyncValue<ShelfDto?>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(ShelfMutations)
const shelfMutationsProvider = ShelfMutationsProvider._();

final class ShelfMutationsProvider
    extends $AsyncNotifierProvider<ShelfMutations, void> {
  const ShelfMutationsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'shelfMutationsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$shelfMutationsHash();

  @$internal
  @override
  ShelfMutations create() => ShelfMutations();
}

String _$shelfMutationsHash() => r'53546f1223cdf67af6b6c5fdcbe7c851f0adc2fe';

abstract class _$ShelfMutations extends $AsyncNotifier<void> {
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
