import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/core/services/api/extensions/response_extension.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/services/api/helper_models/handle_rest_response.dart';
import 'package:vaps_erp/core/services/api/helper_models/id_request.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/core/services/api/rest_client.dart';
import 'package:vaps_erp/core/utils/type_cast.dart';
import 'package:vaps_erp/features/definition_cards/data/dtos/product_group_request.dart';
import 'package:vaps_erp/features/products/data/dto/filters_request.dart';

final mainGroupCardsServiceProvider =
    Provider.autoDispose<MainGroupCardsService>(
      (ref) => MainGroupCardsService(ref.read(restClientProvider)),
      name: 'mainGroupCardsServiceProvider',
    );

class MainGroupCardsService {
  final RestClient _client;
  const MainGroupCardsService(this._client);

  static const String path = '/api/stock/main-group';

  AsyncPaginated<NameRefDto> getGroups(
    FiltersRequest request, {
    CancelToken? cancelToken,
  }) async {
    final RestResponse response = await _client.post<APIMap>(
      '$path/list',
      data: request.toJson(),
      cancelToken: cancelToken,
    );

    return response.toPaginated(NameRefDto.fromJson);
  }

  Future<void> create(
    StockGroupCardsRequest request, {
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

  Future<void> patch(
    StockGroupCardsRequest request, {
    CancelToken? cancelToken,
  }) async {
    final RestResponse response = await _client.patch<APIMap>(
      '$path/${request.id}',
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
