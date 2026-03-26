import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/core/services/api/extensions/response_extension.dart';
import 'package:vaps_erp/core/services/api/helper_models/id_request.dart';
import 'package:vaps_erp/core/services/api/rest_client.dart';
import 'package:vaps_erp/core/services/api/helper_models/handle_rest_response.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/core/utils/type_cast.dart';
import 'package:vaps_erp/features/products/data/dto/filters_request.dart';
import 'package:vaps_erp/features/units/data/dtos/unit_dto.dart';
import 'package:vaps_erp/features/units/data/dtos/unit_request.dart';

final unitsServiceProvider = Provider.autoDispose<UnitsService>(
  (ref) => UnitsService(ref.read(restClientProvider)),
  name: 'unitsServiceProvider',
);

class UnitsService {
  final RestClient _client;
  const UnitsService(this._client);

  static const String unitPath = '/api/unit';

  AsyncPaginated<UnitDto> getUnits(
    FiltersRequest request, {
    CancelToken? cancelToken,
  }) async {
    final RestResponse response = await _client.post<APIMap>(
      '$unitPath/list',
      data: request.toJson(),
      cancelToken: cancelToken,
    );

    return response.toPaginated<UnitDto>(UnitDto.fromJson);
  }

  Future<UnitDto> getById(IdRequest request, {CancelToken? cancelToken}) async {
    final RestResponse response = await _client.get<APIMap>(
      '$unitPath/${request.id}',
      cancelToken: cancelToken,
    );

    return handleRestResponse(
      response,
      (Object? json) => UnitDto.fromJson(json as APIMap),
    );
  }

  Future<void> create(
    UnitRequest request, {
    CancelToken? cancelToken,
  }) async {
    final RestResponse response = await _client.post<APIMap>(
      unitPath,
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
      '$unitPath/${request.id}',
      cancelToken: cancelToken,
    );

    // Для обработки error payload в response
    handleRestResponse(response, (Object? json) {});
  }
}
