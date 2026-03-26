import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/core/services/api/extensions/response_extension.dart';
import 'package:vaps_erp/core/services/api/helper_models/handle_rest_response.dart';
import 'package:vaps_erp/core/services/api/helper_models/id_request.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/core/services/api/rest_client.dart';
import 'package:vaps_erp/core/utils/type_cast.dart';
import 'package:vaps_erp/features/barcodes/data/dtos/barcode_dto.dart';
import 'package:vaps_erp/features/barcodes/data/dtos/barcode_request.dart';
import 'package:vaps_erp/features/barcodes/data/dtos/barcode_unit_dto.dart';
import 'package:vaps_erp/features/products/data/dto/filters_request.dart';
import 'package:vaps_erp/features/products/data/dto/product_short_dto.dart';

final barcodesServiceProvider = Provider.autoDispose<BarcodesService>(
  (ref) => BarcodesService(ref.read(restClientProvider)),
  name: 'barcodesServiceProvider',
);

class BarcodesService {
  final RestClient _client;
  const BarcodesService(this._client);

  static const String barcodePath = '/api/stock/barcode';
  static const String stockPath = '/api/stock/list';
  static const String unitPath = '/api/stock/stock-unit/list';

  AsyncPaginated<BarcodeDto> getBarcodes(
    FiltersRequest request, {
    CancelToken? cancelToken,
  }) async {
    final RestResponse response = await _client.post<APIMap>(
      '$barcodePath/list',
      data: request.toJson(),
      cancelToken: cancelToken,
    );

    return response.toPaginated<BarcodeDto>(BarcodeDto.fromJson);
  }

  Future<bool> hasBarcode(
    FiltersRequest request, {
    CancelToken? cancelToken,
  }) async {
    final RestResponse response = await _client.post<APIMap>(
      '$barcodePath/list',
      data: request.toJson(),
      cancelToken: cancelToken,
    );

    final result = response.toPaginated<BarcodeDto>(BarcodeDto.fromJson);
    return result.content.isNotEmpty == true;
  }

  @Deprecated('Use getProducts in `ProductsService` instead')
  AsyncPaginated<ProductShortDto> getStocks(
    FiltersRequest request, {
    CancelToken? cancelToken,
  }) async {
    final RestResponse response = await _client.post<APIMap>(
      stockPath,
      data: request.toJson(),
      cancelToken: cancelToken,
    );

    return response.toPaginated<ProductShortDto>(ProductShortDto.fromJson);
  }

  AsyncPaginated<BarcodeUnitDto> getUnits(
    FiltersRequest request, {
    CancelToken? cancelToken,
  }) async {
    final RestResponse response = await _client.post<APIMap>(
      unitPath,
      data: request.toJson(),
      cancelToken: cancelToken,
    );

    return response.toPaginated<BarcodeUnitDto>(BarcodeUnitDto.fromJson);
  }

  Future<BarcodeDto> getById(
    IdRequest request, {
    CancelToken? cancelToken,
  }) async {
    final RestResponse response = await _client.get<APIMap>(
      '$barcodePath/${request.id}',
      cancelToken: cancelToken,
    );

    return handleRestResponse(
      response,
      (Object? json) => BarcodeDto.fromJson(json as APIMap),
    );
  }

  Future<void> create(
    BarcodeRequest request, {
    CancelToken? cancelToken,
  }) async {
    final RestResponse response = await _client.post<APIMap>(
      barcodePath,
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
      '$barcodePath/${request.id}',
      cancelToken: cancelToken,
    );

    // Для обработки error payload в response
    handleRestResponse(response, (Object? json) {});
  }
}
