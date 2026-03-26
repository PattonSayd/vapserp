// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'categories_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CategoriesNotifier)
const categoriesProvider = CategoriesNotifierFamily._();

final class CategoriesNotifierProvider
    extends $AsyncNotifierProvider<CategoriesNotifier, PaginatedData<NameRef>> {
  const CategoriesNotifierProvider._({
    required CategoriesNotifierFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'categoriesProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$categoriesNotifierHash();

  @override
  String toString() {
    return r'categoriesProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  CategoriesNotifier create() => CategoriesNotifier();

  @override
  bool operator ==(Object other) {
    return other is CategoriesNotifierProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$categoriesNotifierHash() =>
    r'0432a22aadaa31fc1a6c128b28ca45576264a4d5';

final class CategoriesNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          CategoriesNotifier,
          AsyncValue<PaginatedData<NameRef>>,
          PaginatedData<NameRef>,
          FutureOr<PaginatedData<NameRef>>,
          String
        > {
  const CategoriesNotifierFamily._()
    : super(
        retry: null,
        name: r'categoriesProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  CategoriesNotifierProvider call(String query) =>
      CategoriesNotifierProvider._(argument: query, from: this);

  @override
  String toString() => r'categoriesProvider';
}

abstract class _$CategoriesNotifier
    extends $AsyncNotifier<PaginatedData<NameRef>> {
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

@ProviderFor(CategoriesMutation)
const categoriesMutationProvider = CategoriesMutationProvider._();

final class CategoriesMutationProvider
    extends $AsyncNotifierProvider<CategoriesMutation, void> {
  const CategoriesMutationProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'categoriesMutationProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$categoriesMutationHash();

  @$internal
  @override
  CategoriesMutation create() => CategoriesMutation();
}

String _$categoriesMutationHash() =>
    r'f076bf7464922f2589527a9fca52483607580a17';

abstract class _$CategoriesMutation extends $AsyncNotifier<void> {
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
