// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'units_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(getUnits)
const getUnitsProvider = GetUnitsFamily._();

final class GetUnitsProvider
    extends
        $FunctionalProvider<
          AsyncValue<PaginatedData<Unit>>,
          PaginatedData<Unit>,
          FutureOr<PaginatedData<Unit>>
        >
    with
        $FutureModifier<PaginatedData<Unit>>,
        $FutureProvider<PaginatedData<Unit>> {
  const GetUnitsProvider._({
    required GetUnitsFamily super.from,
    required QueryPageArgs super.argument,
  }) : super(
         retry: null,
         name: r'getUnitsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$getUnitsHash();

  @override
  String toString() {
    return r'getUnitsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<PaginatedData<Unit>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<PaginatedData<Unit>> create(Ref ref) {
    final argument = this.argument as QueryPageArgs;
    return getUnits(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is GetUnitsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$getUnitsHash() => r'aa54a19a45d11c7017b33c6a17fa8ffdf512151c';

final class GetUnitsFamily extends $Family
    with
        $FunctionalFamilyOverride<
          FutureOr<PaginatedData<Unit>>,
          QueryPageArgs
        > {
  const GetUnitsFamily._()
    : super(
        retry: null,
        name: r'getUnitsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  GetUnitsProvider call(QueryPageArgs arg) =>
      GetUnitsProvider._(argument: arg, from: this);

  @override
  String toString() => r'getUnitsProvider';
}

@ProviderFor(GetUnitById)
const getUnitByIdProvider = GetUnitByIdProvider._();

final class GetUnitByIdProvider
    extends $AsyncNotifierProvider<GetUnitById, Unit?> {
  const GetUnitByIdProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getUnitByIdProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getUnitByIdHash();

  @$internal
  @override
  GetUnitById create() => GetUnitById();
}

String _$getUnitByIdHash() => r'ac57baebd077c2708781a47f7dd573dcd1dfd8e5';

abstract class _$GetUnitById extends $AsyncNotifier<Unit?> {
  FutureOr<Unit?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<AsyncValue<Unit?>, Unit?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<Unit?>, Unit?>,
              AsyncValue<Unit?>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(UnitMautations)
const unitMautationsProvider = UnitMautationsProvider._();

final class UnitMautationsProvider
    extends $AsyncNotifierProvider<UnitMautations, void> {
  const UnitMautationsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'unitMautationsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$unitMautationsHash();

  @$internal
  @override
  UnitMautations create() => UnitMautations();
}

String _$unitMautationsHash() => r'e8c2b6a05dc1ba43df64b8420141ca640997cc17';

abstract class _$UnitMautations extends $AsyncNotifier<void> {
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
