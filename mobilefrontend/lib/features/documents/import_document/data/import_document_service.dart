import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/core/services/api/extensions/response_extension.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/core/services/api/rest_client.dart';
import 'package:vaps_erp/core/utils/type_cast.dart';
import 'package:vaps_erp/features/documents/import_document/data/import_document_dto.dart';
import 'package:vaps_erp/features/products/data/dto/filters_request.dart';

final importDocumentServiceProvider =
    Provider.autoDispose<ImportDocumentService>(
      (ref) => ImportDocumentService(ref.read(restClientProvider)),
      name: 'importDocumentServiceProvider',
    );

class ImportDocumentService {
  final RestClient _client;

  const ImportDocumentService(this._client);
  static const String path = '/api/purchasing/import-document';

  AsyncPaginated<ImportDocumentDto> getImportDocuments(
    FiltersRequest request, {
    CancelToken? cancelToken,
  }) async {
    final RestResponse response = await _client.post<APIMap>(
      '$path/list',
      data: request.toJson(),
      cancelToken: cancelToken,
    );

    return response.toPaginated<ImportDocumentDto>(ImportDocumentDto.fromJson);
  }
}
