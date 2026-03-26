// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'project_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ProjectNotifier)
const projectProvider = ProjectNotifierFamily._();

final class ProjectNotifierProvider
    extends $AsyncNotifierProvider<ProjectNotifier, PaginatedData<NameRef>> {
  const ProjectNotifierProvider._({
    required ProjectNotifierFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'projectProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$projectNotifierHash();

  @override
  String toString() {
    return r'projectProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  ProjectNotifier create() => ProjectNotifier();

  @override
  bool operator ==(Object other) {
    return other is ProjectNotifierProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$projectNotifierHash() => r'50b898d97fbf1730f577b9db702d58c2fe6d2b29';

final class ProjectNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          ProjectNotifier,
          AsyncValue<PaginatedData<NameRef>>,
          PaginatedData<NameRef>,
          FutureOr<PaginatedData<NameRef>>,
          String
        > {
  const ProjectNotifierFamily._()
    : super(
        retry: null,
        name: r'projectProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ProjectNotifierProvider call(String query) =>
      ProjectNotifierProvider._(argument: query, from: this);

  @override
  String toString() => r'projectProvider';
}

abstract class _$ProjectNotifier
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
