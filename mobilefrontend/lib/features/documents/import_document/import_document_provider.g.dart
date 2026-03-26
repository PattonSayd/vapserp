// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'import_document_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ImportDocumentNotifier)
const importDocumentProvider = ImportDocumentNotifierFamily._();

final class ImportDocumentNotifierProvider
    extends
        $AsyncNotifierProvider<
          ImportDocumentNotifier,
          PaginatedData<ImportDocumentVm>
        > {
  const ImportDocumentNotifierProvider._({
    required ImportDocumentNotifierFamily super.from,
    required (String, String?) super.argument,
  }) : super(
         retry: null,
         name: r'importDocumentProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$importDocumentNotifierHash();

  @override
  String toString() {
    return r'importDocumentProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  ImportDocumentNotifier create() => ImportDocumentNotifier();

  @override
  bool operator ==(Object other) {
    return other is ImportDocumentNotifierProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$importDocumentNotifierHash() =>
    r'0d9d27aa1d290c563cc8bb3b9e753ecca305b008';

final class ImportDocumentNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          ImportDocumentNotifier,
          AsyncValue<PaginatedData<ImportDocumentVm>>,
          PaginatedData<ImportDocumentVm>,
          FutureOr<PaginatedData<ImportDocumentVm>>,
          (String, String?)
        > {
  const ImportDocumentNotifierFamily._()
    : super(
        retry: null,
        name: r'importDocumentProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ImportDocumentNotifierProvider call(String query, String? byCustomerId) =>
      ImportDocumentNotifierProvider._(
        argument: (query, byCustomerId),
        from: this,
      );

  @override
  String toString() => r'importDocumentProvider';
}

abstract class _$ImportDocumentNotifier
    extends $AsyncNotifier<PaginatedData<ImportDocumentVm>> {
  late final _$args = ref.$arg as (String, String?);
  String get query => _$args.$1;
  String? get byCustomerId => _$args.$2;

  FutureOr<PaginatedData<ImportDocumentVm>> build(
    String query,
    String? byCustomerId,
  );
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build(_$args.$1, _$args.$2);
    final ref =
        this.ref
            as $Ref<
              AsyncValue<PaginatedData<ImportDocumentVm>>,
              PaginatedData<ImportDocumentVm>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<PaginatedData<ImportDocumentVm>>,
                PaginatedData<ImportDocumentVm>
              >,
              AsyncValue<PaginatedData<ImportDocumentVm>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
