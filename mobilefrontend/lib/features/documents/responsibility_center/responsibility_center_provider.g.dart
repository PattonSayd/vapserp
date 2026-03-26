// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'responsibility_center_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(RespCenterNotifier)
const respCenterProvider = RespCenterNotifierFamily._();

final class RespCenterNotifierProvider
    extends $AsyncNotifierProvider<RespCenterNotifier, PaginatedData<NameRef>> {
  const RespCenterNotifierProvider._({
    required RespCenterNotifierFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'respCenterProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$respCenterNotifierHash();

  @override
  String toString() {
    return r'respCenterProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  RespCenterNotifier create() => RespCenterNotifier();

  @override
  bool operator ==(Object other) {
    return other is RespCenterNotifierProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$respCenterNotifierHash() =>
    r'c4a689e8bd073c05555d52ac21e49ca0e05e13d8';

final class RespCenterNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          RespCenterNotifier,
          AsyncValue<PaginatedData<NameRef>>,
          PaginatedData<NameRef>,
          FutureOr<PaginatedData<NameRef>>,
          String
        > {
  const RespCenterNotifierFamily._()
    : super(
        retry: null,
        name: r'respCenterProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  RespCenterNotifierProvider call(String query) =>
      RespCenterNotifierProvider._(argument: query, from: this);

  @override
  String toString() => r'respCenterProvider';
}

abstract class _$RespCenterNotifier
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
