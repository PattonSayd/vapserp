import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/core/services/api/extensions/response_extension.dart';
import 'package:vaps_erp/core/services/api/helper_models/id_request.dart';
import 'package:vaps_erp/core/services/api/rest_client.dart';
import 'package:vaps_erp/core/services/api/helper_models/handle_rest_response.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/core/utils/type_cast.dart';
import 'package:vaps_erp/features/definition_cards/shelves/shelf_dto.dart';
import 'package:vaps_erp/features/products/data/dto/filters_request.dart';

final shelfServiceProvider = Provider.autoDispose<ShelfService>(
  (ref) => ShelfService(ref.read(restClientProvider)),
  name: 'shelfServiceProvider',
);

class ShelfService {
  final RestClient _client;
  const ShelfService(this._client);

  static const String path = '/api/stock/shelf';

  AsyncPaginated<ShelfDto> getShelves(
    FiltersRequest request, {
    CancelToken? cancelToken,
  }) async {
    final RestResponse response = await _client.post<APIMap>(
      '$path/list',
      data: request.toJson(),
      cancelToken: cancelToken,
    );

    return response.toPaginated<ShelfDto>(ShelfDto.fromJson);
  }

  Future<ShelfDto> getById(
    IdRequest request, {
    CancelToken? cancelToken,
  }) async {
    final RestResponse response = await _client.get<APIMap>(
      '$path/${request.id}',
      cancelToken: cancelToken,
    );

    return handleRestResponse(
      response,
      (Object? json) => ShelfDto.fromJson(json as APIMap),
    );
  }

  Future<void> create(
    ShelfRequest request, {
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
