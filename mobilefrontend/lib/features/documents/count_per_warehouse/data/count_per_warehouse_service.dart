import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/core/services/api/helper_models/handle_rest_response.dart';
import 'package:vaps_erp/core/services/api/rest_client.dart';
import 'package:vaps_erp/core/utils/type_cast.dart';
import 'package:vaps_erp/features/documents/count_per_warehouse/data/count_per_warehouse_dto.dart';
import 'package:vaps_erp/features/documents/count_per_warehouse/data/count_per_warehouse_param.dart';

final countPerWarehouseServiceProvider =
    Provider.autoDispose<CountPerWarehouseService>(
      (ref) => CountPerWarehouseService(ref.read(restClientProvider)),
      name: 'countPerWarehouseServiceProvider',
    );

class CountPerWarehouseService {
  final RestClient _client;
  const CountPerWarehouseService(this._client);

  static const String colorPath =
      '/api/color-movements/summary/getColorCountPerWarehouse';

  static const String sizePath =
      '/api/size-movements/summary/getSizeCountPerWarehouse';

  static const String colorSizePath =
      '/api/stock-movement/summary/getColorSizeBalance';

  Future<Iterable<CountPerWarehouseDto>> getColorCounts({
    required CountPerWarehouseParam param,
    CancelToken? cancelToken,
  }) async {
    final RestResponse response = await _client.get<APIMap>(
      colorPath,
      queryParameters: param.toJson(),
      cancelToken: cancelToken,
    );

    return handleRestResponse(response, CountPerWarehouseDto.asIterableColors);
  }

  Future<Iterable<CountPerWarehouseDto>> getSizeCounts({
    required CountPerWarehouseParam param,
    CancelToken? cancelToken,
  }) async {
    final RestResponse response = await _client.get<APIMap>(
      sizePath,
      queryParameters: param.toJson(),
      cancelToken: cancelToken,
    );

    return handleRestResponse(response, CountPerWarehouseDto.asIterableSizes);
  }

  Future<Iterable<ColorSizePerWarehouseDto>> getColorSizeCounts({
    required CountPerWarehouseParam param,
    CancelToken? cancelToken,
  }) async {
    final RestResponse response = await _client.get<APIMap>(
      colorSizePath,
      queryParameters: param.toJson(),
      cancelToken: cancelToken,
    );

    return handleRestResponse(response, ColorSizePerWarehouseDto.asIterable);
  }
}
