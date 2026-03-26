import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/core/services/api/extensions/response_extension.dart';
import 'package:vaps_erp/core/services/api/helper_models/id_request.dart';
import 'package:vaps_erp/core/services/api/rest_client.dart';
import 'package:vaps_erp/core/services/api/helper_models/handle_rest_response.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/core/utils/type_cast.dart';
import 'package:vaps_erp/features/products/data/dto/filters_request.dart';
import 'package:vaps_erp/features/warehouses/data/dtos/warehouse_dto.dart';
import 'package:vaps_erp/features/warehouses/data/dtos/warehouse_request.dart';

final warehouseServiceProvider = Provider.autoDispose<WarehouseService>(
  (ref) => WarehouseService(ref.read(restClientProvider)),
  name: 'warehouseServiceProvider',
);

class WarehouseService {
  final RestClient _client;
  const WarehouseService(this._client);

  static const String path = '/api/warehouse';

  AsyncPaginated<WarehouseDto> getWarehouses(
    FiltersRequest request, {
    CancelToken? cancelToken,
  }) async {
    final RestResponse response = await _client.post<APIMap>(
      '$path/list',
      data: request.toJson(),
      cancelToken: cancelToken,
    );

    return response.toPaginated<WarehouseDto>(WarehouseDto.fromJson);
  }

  Future<WarehouseDto> getById(
    IdRequest request, {
    CancelToken? cancelToken,
  }) async {
    final RestResponse response = await _client.get<APIMap>(
      '$path/${request.id}',
      cancelToken: cancelToken,
    );

    return handleRestResponse(
      response,
      (Object? json) => WarehouseDto.fromJson(json as APIMap),
    );
  }

  Future<void> create(
    WarehouseRequest request, {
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

  Future<void> updateUnit({
    required String path,
    CancelToken? cancelToken,
  }) async {}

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
