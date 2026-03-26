// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_taxes_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(getTaxes)
const getTaxesProvider = GetTaxesFamily._();

final class GetTaxesProvider
    extends
        $FunctionalProvider<
          AsyncValue<PaginatedData<TaxBo>>,
          PaginatedData<TaxBo>,
          FutureOr<PaginatedData<TaxBo>>
        >
    with
        $FutureModifier<PaginatedData<TaxBo>>,
        $FutureProvider<PaginatedData<TaxBo>> {
  const GetTaxesProvider._({
    required GetTaxesFamily super.from,
    required QueryPageArgs super.argument,
  }) : super(
         retry: null,
         name: r'getTaxesProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$getTaxesHash();

  @override
  String toString() {
    return r'getTaxesProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<PaginatedData<TaxBo>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<PaginatedData<TaxBo>> create(Ref ref) {
    final argument = this.argument as QueryPageArgs;
    return getTaxes(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is GetTaxesProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$getTaxesHash() => r'363eb3ac695f2d7e066c3260a99503389e053ddc';

final class GetTaxesFamily extends $Family
    with
        $FunctionalFamilyOverride<
          FutureOr<PaginatedData<TaxBo>>,
          QueryPageArgs
        > {
  const GetTaxesFamily._()
    : super(
        retry: null,
        name: r'getTaxesProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  GetTaxesProvider call(QueryPageArgs args) =>
      GetTaxesProvider._(argument: args, from: this);

  @override
  String toString() => r'getTaxesProvider';
}

@ProviderFor(GetTaxById)
const getTaxByIdProvider = GetTaxByIdProvider._();

final class GetTaxByIdProvider
    extends $AsyncNotifierProvider<GetTaxById, TaxBo?> {
  const GetTaxByIdProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getTaxByIdProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getTaxByIdHash();

  @$internal
  @override
  GetTaxById create() => GetTaxById();
}

String _$getTaxByIdHash() => r'206da9f28648ffa91327fb580372436e2fa0d9e5';

abstract class _$GetTaxById extends $AsyncNotifier<TaxBo?> {
  FutureOr<TaxBo?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<AsyncValue<TaxBo?>, TaxBo?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<TaxBo?>, TaxBo?>,
              AsyncValue<TaxBo?>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
