// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sale_waybill_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(SaleWaybillListNotifier)
const saleWaybillListProvider = SaleWaybillListNotifierFamily._();

final class SaleWaybillListNotifierProvider
    extends
        $AsyncNotifierProvider<
          SaleWaybillListNotifier,
          PaginatedData<SaleWaybillVm>
        > {
  const SaleWaybillListNotifierProvider._({
    required SaleWaybillListNotifierFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'saleWaybillListProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$saleWaybillListNotifierHash();

  @override
  String toString() {
    return r'saleWaybillListProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  SaleWaybillListNotifier create() => SaleWaybillListNotifier();

  @override
  bool operator ==(Object other) {
    return other is SaleWaybillListNotifierProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$saleWaybillListNotifierHash() =>
    r'dfe36c08e1175a989588baa541f180faa7169a8f';

final class SaleWaybillListNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          SaleWaybillListNotifier,
          AsyncValue<PaginatedData<SaleWaybillVm>>,
          PaginatedData<SaleWaybillVm>,
          FutureOr<PaginatedData<SaleWaybillVm>>,
          String
        > {
  const SaleWaybillListNotifierFamily._()
    : super(
        retry: null,
        name: r'saleWaybillListProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  SaleWaybillListNotifierProvider call(String query) =>
      SaleWaybillListNotifierProvider._(argument: query, from: this);

  @override
  String toString() => r'saleWaybillListProvider';
}

abstract class _$SaleWaybillListNotifier
    extends $AsyncNotifier<PaginatedData<SaleWaybillVm>> {
  late final _$args = ref.$arg as String;
  String get query => _$args;

  FutureOr<PaginatedData<SaleWaybillVm>> build(String query);
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build(_$args);
    final ref =
        this.ref
            as $Ref<
              AsyncValue<PaginatedData<SaleWaybillVm>>,
              PaginatedData<SaleWaybillVm>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<PaginatedData<SaleWaybillVm>>,
                PaginatedData<SaleWaybillVm>
              >,
              AsyncValue<PaginatedData<SaleWaybillVm>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(SaleWaybillByIdNotifier)
const saleWaybillByIdProvider = SaleWaybillByIdNotifierProvider._();

final class SaleWaybillByIdNotifierProvider
    extends
        $AsyncNotifierProvider<
          SaleWaybillByIdNotifier,
          SaleWaybillHeaderDetailsVm?
        > {
  const SaleWaybillByIdNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'saleWaybillByIdProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$saleWaybillByIdNotifierHash();

  @$internal
  @override
  SaleWaybillByIdNotifier create() => SaleWaybillByIdNotifier();
}

String _$saleWaybillByIdNotifierHash() =>
    r'3de060e3f04ecefcffb2c46cefe8f2a64056070d';

abstract class _$SaleWaybillByIdNotifier
    extends $AsyncNotifier<SaleWaybillHeaderDetailsVm?> {
  FutureOr<SaleWaybillHeaderDetailsVm?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref
            as $Ref<
              AsyncValue<SaleWaybillHeaderDetailsVm?>,
              SaleWaybillHeaderDetailsVm?
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<SaleWaybillHeaderDetailsVm?>,
                SaleWaybillHeaderDetailsVm?
              >,
              AsyncValue<SaleWaybillHeaderDetailsVm?>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(SaleWaybillMutationNotifier)
const saleWaybillMutationProvider = SaleWaybillMutationNotifierProvider._();

final class SaleWaybillMutationNotifierProvider
    extends $AsyncNotifierProvider<SaleWaybillMutationNotifier, void> {
  const SaleWaybillMutationNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'saleWaybillMutationProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$saleWaybillMutationNotifierHash();

  @$internal
  @override
  SaleWaybillMutationNotifier create() => SaleWaybillMutationNotifier();
}

String _$saleWaybillMutationNotifierHash() =>
    r'47e5af058276b4df8a01b20064f847cd3ed781dc';

abstract class _$SaleWaybillMutationNotifier extends $AsyncNotifier<void> {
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
