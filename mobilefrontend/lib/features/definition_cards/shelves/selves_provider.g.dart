// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'selves_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ShelvesNotifier)
const shelvesProvider = ShelvesNotifierFamily._();

final class ShelvesNotifierProvider
    extends $AsyncNotifierProvider<ShelvesNotifier, PaginatedData<Shelf>> {
  const ShelvesNotifierProvider._({
    required ShelvesNotifierFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'shelvesProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$shelvesNotifierHash();

  @override
  String toString() {
    return r'shelvesProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  ShelvesNotifier create() => ShelvesNotifier();

  @override
  bool operator ==(Object other) {
    return other is ShelvesNotifierProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$shelvesNotifierHash() => r'cc318ccc4f34b7287466ebac762591974d303a24';

final class ShelvesNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          ShelvesNotifier,
          AsyncValue<PaginatedData<Shelf>>,
          PaginatedData<Shelf>,
          FutureOr<PaginatedData<Shelf>>,
          String
        > {
  const ShelvesNotifierFamily._()
    : super(
        retry: null,
        name: r'shelvesProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ShelvesNotifierProvider call(String query) =>
      ShelvesNotifierProvider._(argument: query, from: this);

  @override
  String toString() => r'shelvesProvider';
}

abstract class _$ShelvesNotifier extends $AsyncNotifier<PaginatedData<Shelf>> {
  late final _$args = ref.$arg as String;
  String get query => _$args;

  FutureOr<PaginatedData<Shelf>> build(String query);
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build(_$args);
    final ref =
        this.ref
            as $Ref<AsyncValue<PaginatedData<Shelf>>, PaginatedData<Shelf>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<PaginatedData<Shelf>>,
                PaginatedData<Shelf>
              >,
              AsyncValue<PaginatedData<Shelf>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(ShelvesMutation)
const shelvesMutationProvider = ShelvesMutationProvider._();

final class ShelvesMutationProvider
    extends $AsyncNotifierProvider<ShelvesMutation, void> {
  const ShelvesMutationProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'shelvesMutationProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$shelvesMutationHash();

  @$internal
  @override
  ShelvesMutation create() => ShelvesMutation();
}

String _$shelvesMutationHash() => r'8994fba68870ebfa0a33495e757fb8388106753d';

abstract class _$ShelvesMutation extends $AsyncNotifier<void> {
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
