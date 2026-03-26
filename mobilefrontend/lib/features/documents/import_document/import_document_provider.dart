import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaps_erp/core/extensions/auto_dispose_ref_extension.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/definition_cards/presentation/groups_common_provider.dart';
import 'package:vaps_erp/features/documents/import_document/data/import_document_repository.dart';
import 'package:vaps_erp/features/documents/import_document/domain/import_document_vm.dart';
import 'package:vaps_erp/features/documents/responsibility_center/responsibility_center_provider.dart';
part 'import_document_provider.g.dart';

@riverpod
class ImportDocumentNotifier extends _$ImportDocumentNotifier
    with PagedNotifier<ImportDocumentVm> {
  @override
  FutureOr<PaginatedData<ImportDocumentVm>> build(
    String query,
    String? byCustomerId,
  ) async {
    return loadData((query: query, page: 0));
  }

  @override
  FutureOr<PaginatedData<ImportDocumentVm>> loadData(QueryPageArgs args) async {
    final repo = ref.watch(importDocumentRepositoryProvider);
    final CancelToken cancelToken = ref.cancelToken();
    return repo.getImportDocuments(
      args,
      id: byCustomerId,
      cancelToken: cancelToken,
    );
  }
}
