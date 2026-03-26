import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/core/services/api/extensions/response_extension.dart';
import 'package:vaps_erp/core/services/api/helper_models/id_request.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/core/services/api/rest_client.dart';
import 'package:vaps_erp/core/services/api/helper_models/handle_rest_response.dart';
import 'package:vaps_erp/core/utils/type_cast.dart';
import 'package:vaps_erp/features/product_definitions/data/dtos/product_definitions_request.dart';
import 'package:vaps_erp/features/products/data/dto/product_short_dto.dart';
import 'package:vaps_erp/features/products/data/dto/filters_request.dart';
import 'package:vaps_erp/features/products/data/dto/product_dto.dart';
import 'package:vaps_erp/features/products/presentation/products_provider.dart';

final productsServiceProvider = Provider.autoDispose<ProductsService>(
  (ref) => ProductsService(ref.read(restClientProvider)),
  name: 'productsServiceProvider',
);

class ProductsService {
  final RestClient _client;

  const ProductsService(this._client);
  static const String path = '/api/stock';

  AsyncPaginated<ProductDto> getProducts(
    FiltersRequest request, {
    ProductQueryParams? params,
    CancelToken? cancelToken,
  }) async {
    final response = await _client.post<APIMap>(
      '$path/listWithPrices',
      data: request.toJson(),
      queryParameters: params?.toJson(),
      cancelToken: cancelToken,
    );

    return response.toPaginated<ProductDto>(ProductDto.fromJson);
  }

  AsyncPaginated<ProductShortDto> getProductsShort(
    FiltersRequest request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _client.post<APIMap>(
      '$path/list',
      data: request.toJson(),
      cancelToken: cancelToken,
    );

    return response.toPaginated<ProductShortDto>(ProductShortDto.fromJson);
  }

  Future<ProductDto> getById(
    IdRequest request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _client.get<APIMap>(
      '$path/${request.id}',
      cancelToken: cancelToken,
    );

    return handleRestResponse(
      response,
      (Object? json) => ProductDto.fromJson(json as APIMap),
    );
  }

  Future<void> create(
    ProductDefinitionsRequest request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _client.post<APIMap>(
      path,
      data: request.toJson(),
      cancelToken: cancelToken,
    );

    // Для обработки error payload в response
    handleRestResponse(response, (Object? json) {});
  }
}
