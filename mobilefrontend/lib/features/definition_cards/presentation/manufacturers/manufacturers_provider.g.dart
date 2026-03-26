// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'manufacturers_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ManufacturersNotifier)
const manufacturersProvider = ManufacturersNotifierFamily._();

final class ManufacturersNotifierProvider
    extends
        $AsyncNotifierProvider<ManufacturersNotifier, PaginatedData<NameRef>> {
  const ManufacturersNotifierProvider._({
    required ManufacturersNotifierFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'manufacturersProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$manufacturersNotifierHash();

  @override
  String toString() {
    return r'manufacturersProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  ManufacturersNotifier create() => ManufacturersNotifier();

  @override
  bool operator ==(Object other) {
    return other is ManufacturersNotifierProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$manufacturersNotifierHash() =>
    r'9174c118850586f7431f3ab8417a2d4ffe107fc1';

final class ManufacturersNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          ManufacturersNotifier,
          AsyncValue<PaginatedData<NameRef>>,
          PaginatedData<NameRef>,
          FutureOr<PaginatedData<NameRef>>,
          String
        > {
  const ManufacturersNotifierFamily._()
    : super(
        retry: null,
        name: r'manufacturersProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ManufacturersNotifierProvider call(String query) =>
      ManufacturersNotifierProvider._(argument: query, from: this);

  @override
  String toString() => r'manufacturersProvider';
}

abstract class _$ManufacturersNotifier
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
