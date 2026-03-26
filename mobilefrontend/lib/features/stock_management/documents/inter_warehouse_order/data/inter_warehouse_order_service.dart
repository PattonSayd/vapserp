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
import 'package:vaps_erp/features/stock_management/documents/inter_warehouse_order/data/inter_warehouse_order_dto.dart';

final interWarehouseOrderServiceProvider =
    Provider.autoDispose<InterWarehouseOrderService>(
      (ref) => InterWarehouseOrderService(ref.read(restClientProvider)),
      name: 'interWarehouseOrderServiceProvider',
    );

class InterWarehouseOrderService {
  final RestClient _client;
  const InterWarehouseOrderService(this._client);

  static const String path = '/api/purchasing/inter-warehouse-order';

  AsyncPaginated<InterWarehouseOrderListItemDto> getList(
    FiltersRequest request, {
    CancelToken? cancelToken,
  }) async {
    final RestResponse response = await _client.post<APIMap>(
      '$path/list',
      data: request.toJson(),
      cancelToken: cancelToken,
    );

    return response.toPaginated<InterWarehouseOrderListItemDto>(
      InterWarehouseOrderListItemDto.fromJson,
    );
  }

  Future<InterWarehouseOrderHeaderDetailsDto> getById(
    IdRequest request, {
    CancelToken? cancelToken,
  }) async {
    final RestResponse response = await _client.get<APIMap>(
      '$path/${request.id}',
      cancelToken: cancelToken,
    );

    return handleRestResponse(
      response,
      (Object? json) =>
          InterWarehouseOrderHeaderDetailsDto.fromJson(json as APIMap),
    );
  }

  Future<void> create(
    DocumentHeaderRequest request, {
    CancelToken? cancelToken,
  }) async {
    final RestResponse response = await _client.post<APIMap>(
      path,
      data: request.toJsonInterWarehouseOrder(),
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
