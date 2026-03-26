// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'barcodes_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(HasStockBarcodeLazy)
const hasStockBarcodeLazyProvider = HasStockBarcodeLazyProvider._();

final class HasStockBarcodeLazyProvider
    extends $AsyncNotifierProvider<HasStockBarcodeLazy, bool?> {
  const HasStockBarcodeLazyProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'hasStockBarcodeLazyProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$hasStockBarcodeLazyHash();

  @$internal
  @override
  HasStockBarcodeLazy create() => HasStockBarcodeLazy();
}

String _$hasStockBarcodeLazyHash() =>
    r'dbcde5e074bbded289b937bdccb6f8f71b5cbab2';

abstract class _$HasStockBarcodeLazy extends $AsyncNotifier<bool?> {
  FutureOr<bool?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<AsyncValue<bool?>, bool?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<bool?>, bool?>,
              AsyncValue<bool?>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
