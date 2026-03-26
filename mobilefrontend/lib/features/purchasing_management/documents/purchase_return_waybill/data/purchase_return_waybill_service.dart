import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/core/services/api/extensions/response_extension.dart';
import 'package:vaps_erp/core/services/api/helper_models/handle_rest_response.dart';
import 'package:vaps_erp/core/services/api/helper_models/id_request.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/core/services/api/rest_client.dart';
import 'package:vaps_erp/core/utils/type_cast.dart';
import 'package:vaps_erp/features/documents/models/document_request.dart';
import 'package:vaps_erp/features/sale_management/documents/sale_waybill/data/sale_waybill_dto.dart';
import 'package:vaps_erp/features/products/data/dto/filters_request.dart';

final purchaseReturnWaybillServiceProvider =
    Provider.autoDispose<PurchaseReturnWaybillService>(
      (ref) => PurchaseReturnWaybillService(ref.read(restClientProvider)),
      name: 'purchaseReturnWaybillServiceProvider',
    );

class PurchaseReturnWaybillService {
  final RestClient _client;
  const PurchaseReturnWaybillService(this._client);

  static const String path = '/api/movement/purchase-return-waybill';

  AsyncPaginated<SaleWaybillDto> getList(
    FiltersRequest request, {
    CancelToken? cancelToken,
  }) async {
    final RestResponse response = await _client.post<APIMap>(
      '$path/list',
      data: request.toJson(),
      cancelToken: cancelToken,
    );

    return response.toPaginated<SaleWaybillDto>(SaleWaybillDto.fromJson);
  }

  Future<SaleWaybillHeaderDetailsDto> getById(
    IdRequest request, {
    CancelToken? cancelToken,
  }) async {
    final RestResponse response = await _client.get<APIMap>(
      '$path/${request.id}',
      cancelToken: cancelToken,
    );

    return handleRestResponse(
      response,
      (Object? json) => SaleWaybillHeaderDetailsDto.fromJson(json as APIMap),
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
