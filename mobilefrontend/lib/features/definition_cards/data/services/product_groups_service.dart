import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/core/services/api/extensions/response_extension.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/services/api/helper_models/handle_rest_response.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/core/services/api/rest_client.dart';
import 'package:vaps_erp/core/utils/type_cast.dart';
import 'package:vaps_erp/features/definition_cards/data/dtos/product_group_request.dart';
import 'package:vaps_erp/features/products/data/dto/filters_request.dart';

final productGroupsServiceProvider = Provider.autoDispose<ProductGroupsService>(
  (ref) => ProductGroupsService(ref.read(restClientProvider)),
  name: 'productGroupsServiceProvider',
);

class ProductGroupsService {
  final RestClient _client;
  const ProductGroupsService(this._client);

  static const String mainGroup = '/api/stock/main-group';
  static const String subgroup = '/api/stock/sub-group';
  static const String manufacturer = '/api/stock/manufacturer';
  static const String category = '/api/stock/category';
  static const String brand = '/api/stock/brand';
  static const String sizeGroup = '/api/stock/size-group';

  AsyncPaginated<NameRefDto> getGroups(
    FiltersRequest request, {
    required String path,
    CancelToken? cancelToken,
  }) async {
    final RestResponse response = await _client.post<APIMap>(
      '$path/list',
      data: request.toJson(),
      cancelToken: cancelToken,
    );

    return response.toPaginated(NameRefDto.fromJson);
  }

  Future<void> createGroup(
    StockGroupCardsRequest request, {
    required String path,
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

  Future<void> updateGroup(
    StockGroupCardsRequest dto, {
    required String path,
    CancelToken? cancelToken,
  }) async {}

  Future<void> deleteGroup(
    StockGroupCardsRequest request, {
    required String path,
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
