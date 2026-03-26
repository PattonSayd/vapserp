// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transfer_exit_warehouse_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(TransferExitWarehouseListNotifier)
const transferExitWarehouseListProvider =
    TransferExitWarehouseListNotifierFamily._();

final class TransferExitWarehouseListNotifierProvider
    extends
        $AsyncNotifierProvider<
          TransferExitWarehouseListNotifier,
          PaginatedData<DocumentBaseViewModel>
        > {
  const TransferExitWarehouseListNotifierProvider._({
    required TransferExitWarehouseListNotifierFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'transferExitWarehouseListProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() =>
      _$transferExitWarehouseListNotifierHash();

  @override
  String toString() {
    return r'transferExitWarehouseListProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  TransferExitWarehouseListNotifier create() =>
      TransferExitWarehouseListNotifier();

  @override
  bool operator ==(Object other) {
    return other is TransferExitWarehouseListNotifierProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$transferExitWarehouseListNotifierHash() =>
    r'192186bde32d75801c84171503c5f0b58aef5c32';

final class TransferExitWarehouseListNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          TransferExitWarehouseListNotifier,
          AsyncValue<PaginatedData<DocumentBaseViewModel>>,
          PaginatedData<DocumentBaseViewModel>,
          FutureOr<PaginatedData<DocumentBaseViewModel>>,
          String
        > {
  const TransferExitWarehouseListNotifierFamily._()
    : super(
        retry: null,
        name: r'transferExitWarehouseListProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  TransferExitWarehouseListNotifierProvider call(String query) =>
      TransferExitWarehouseListNotifierProvider._(argument: query, from: this);

  @override
  String toString() => r'transferExitWarehouseListProvider';
}

abstract class _$TransferExitWarehouseListNotifier
    extends $AsyncNotifier<PaginatedData<DocumentBaseViewModel>> {
  late final _$args = ref.$arg as String;
  String get query => _$args;

  FutureOr<PaginatedData<DocumentBaseViewModel>> build(String query);
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build(_$args);
    final ref =
        this.ref
            as $Ref<
              AsyncValue<PaginatedData<DocumentBaseViewModel>>,
              PaginatedData<DocumentBaseViewModel>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<PaginatedData<DocumentBaseViewModel>>,
                PaginatedData<DocumentBaseViewModel>
              >,
              AsyncValue<PaginatedData<DocumentBaseViewModel>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(TransferExitWarehouseByIdNotifier)
const transferExitWarehouseByIdProvider =
    TransferExitWarehouseByIdNotifierProvider._();

final class TransferExitWarehouseByIdNotifierProvider
    extends
        $AsyncNotifierProvider<
          TransferExitWarehouseByIdNotifier,
          TransferExitWarehouseHeaderDetailsVm?
        > {
  const TransferExitWarehouseByIdNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'transferExitWarehouseByIdProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() =>
      _$transferExitWarehouseByIdNotifierHash();

  @$internal
  @override
  TransferExitWarehouseByIdNotifier create() =>
      TransferExitWarehouseByIdNotifier();
}

String _$transferExitWarehouseByIdNotifierHash() =>
    r'cdadcf59c905791640198d00cbb238711e25e125';

abstract class _$TransferExitWarehouseByIdNotifier
    extends $AsyncNotifier<TransferExitWarehouseHeaderDetailsVm?> {
  FutureOr<TransferExitWarehouseHeaderDetailsVm?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref
            as $Ref<
              AsyncValue<TransferExitWarehouseHeaderDetailsVm?>,
              TransferExitWarehouseHeaderDetailsVm?
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<TransferExitWarehouseHeaderDetailsVm?>,
                TransferExitWarehouseHeaderDetailsVm?
              >,
              AsyncValue<TransferExitWarehouseHeaderDetailsVm?>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(TransferExitWarehouseMutationNotifier)
const transferExitWarehouseMutationProvider =
    TransferExitWarehouseMutationNotifierProvider._();

final class TransferExitWarehouseMutationNotifierProvider
    extends
        $AsyncNotifierProvider<TransferExitWarehouseMutationNotifier, void> {
  const TransferExitWarehouseMutationNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'transferExitWarehouseMutationProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() =>
      _$transferExitWarehouseMutationNotifierHash();

  @$internal
  @override
  TransferExitWarehouseMutationNotifier create() =>
      TransferExitWarehouseMutationNotifier();
}

String _$transferExitWarehouseMutationNotifierHash() =>
    r'e3be4101d1786870343bcdf670d8f82d7134050a';

abstract class _$TransferExitWarehouseMutationNotifier
    extends $AsyncNotifier<void> {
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
