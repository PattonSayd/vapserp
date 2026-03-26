import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/core/services/api/extensions/response_extension.dart';
import 'package:vaps_erp/core/services/api/helper_models/handle_rest_response.dart';
import 'package:vaps_erp/core/services/api/helper_models/id_request.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/core/services/api/rest_client.dart';
import 'package:vaps_erp/core/utils/type_cast.dart';
import 'package:vaps_erp/features/documents/models/document_request.dart';
import 'package:vaps_erp/features/products/data/dto/filters_request.dart';
import 'package:vaps_erp/features/sale_management/documents/sale_invoice/data/sale_invoice_dto.dart';

final saleInvoiceServiceProvider = Provider.autoDispose<SaleInvoiceService>(
  (ref) => SaleInvoiceService(ref.read(restClientProvider)),
  name: 'saleInvoiceServiceProvider',
);

class SaleInvoiceService {
  final RestClient _client;
  const SaleInvoiceService(this._client);

  static const String path = '/api/invoicing/sale-invoice';

  AsyncPaginated<SaleInvoiceListItemDto> getList(
    FiltersRequest request, {
    CancelToken? cancelToken,
  }) async {
    final RestResponse response = await _client.post<APIMap>(
      '$path/list',
      data: request.toJson(),
      cancelToken: cancelToken,
    );

    return response.toPaginated<SaleInvoiceListItemDto>(
      SaleInvoiceListItemDto.fromJson,
    );
  }

  Future<SaleInvoiceHeaderDetailsDto> getById(
    IdRequest request, {
    CancelToken? cancelToken,
  }) async {
    final RestResponse response = await _client.get<APIMap>(
      '$path/${request.id}',
      cancelToken: cancelToken,
    );

    return handleRestResponse(
      response,
      (Object? json) => SaleInvoiceHeaderDetailsDto.fromJson(json as APIMap),
    );
  }

  Future<void> create(
    DocumentHeaderRequest request, {
    CancelToken? cancelToken,
  }) async {
    final RestResponse response = await _client.post<APIMap>(
      path,
      data: request.toJson(),
      cancelToken: cancelToken,
    );

    // Для обработки error payload в response
    handleRestResponse(response, (Object? json) {});
  }

  Future<void> delete(
    IdRequest request, {
    CancelToken? cancelToken,
  }) async {
    final RestResponse response = await _client.delete<APIMap>(
      '$path/${request.id}',
      cancelToken: cancelToken,
    );

    // Для обработки error payload в response
    handleRestResponse(response, (Object? json) {});
  }
}
