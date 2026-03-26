// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'main_groups_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(MainGroupsNotifier)
const mainGroupsProvider = MainGroupsNotifierFamily._();

final class MainGroupsNotifierProvider
    extends $AsyncNotifierProvider<MainGroupsNotifier, PaginatedData<NameRef>> {
  const MainGroupsNotifierProvider._({
    required MainGroupsNotifierFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'mainGroupsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$mainGroupsNotifierHash();

  @override
  String toString() {
    return r'mainGroupsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  MainGroupsNotifier create() => MainGroupsNotifier();

  @override
  bool operator ==(Object other) {
    return other is MainGroupsNotifierProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$mainGroupsNotifierHash() =>
    r'7551b3059393b331b098d53cf82e84654aeb8417';

final class MainGroupsNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          MainGroupsNotifier,
          AsyncValue<PaginatedData<NameRef>>,
          PaginatedData<NameRef>,
          FutureOr<PaginatedData<NameRef>>,
          String
        > {
  const MainGroupsNotifierFamily._()
    : super(
        retry: null,
        name: r'mainGroupsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  MainGroupsNotifierProvider call(String query) =>
      MainGroupsNotifierProvider._(argument: query, from: this);

  @override
  String toString() => r'mainGroupsProvider';
}

abstract class _$MainGroupsNotifier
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

@ProviderFor(MainGroupsMutation)
const mainGroupsMutationProvider = MainGroupsMutationProvider._();

final class MainGroupsMutationProvider
    extends $AsyncNotifierProvider<MainGroupsMutation, void> {
  const MainGroupsMutationProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'mainGroupsMutationProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$mainGroupsMutationHash();

  @$internal
  @override
  MainGroupsMutation create() => MainGroupsMutation();
}

String _$mainGroupsMutationHash() =>
    r'5afbf868154c75493bcfc31cd146a783ea3a033f';

abstract class _$MainGroupsMutation extends $AsyncNotifier<void> {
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
