import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/definition_cards/presentation/groups_common_provider.dart';
import 'package:vaps_erp/features/documents/import_document/data/import_document_service.dart';
import 'package:vaps_erp/features/documents/import_document/domain/import_document_vm.dart';
import 'package:vaps_erp/features/products/data/dto/filters_request.dart';

final importDocumentRepositoryProvider =
    Provider.autoDispose<ImportDocumentRepository>(
      (ref) =>
          ImportDocumentRepository(ref.watch(importDocumentServiceProvider)),
      name: 'importDocumentRepositoryProvider',
    );

class ImportDocumentRepository {
  final ImportDocumentService _service;
  const ImportDocumentRepository(this._service);

  Future<PaginatedData<ImportDocumentVm>> getImportDocuments(
    QueryPageArgs args, {
    String? id,
    CancelToken? cancelToken,
  }) async {
    final request = FiltersRequest.search(
      page: args.page,
      filters: [
        ?F.col('name').like(args.query),
        ?F.col('code').like(args.query),
        ?F.col('customer.id').eq(id),
      ],
    );

    final response = await _service.getImportDocuments(
      request,
      cancelToken: cancelToken,
    );

    return response.toEntity;
  }
}
