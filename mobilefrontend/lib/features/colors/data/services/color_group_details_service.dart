import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/core/services/api/extensions/response_extension.dart';
import 'package:vaps_erp/core/services/api/helper_models/handle_rest_response.dart';
import 'package:vaps_erp/core/services/api/helper_models/id_request.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/core/services/api/rest_client.dart';
import 'package:vaps_erp/core/utils/type_cast.dart';
import 'package:vaps_erp/features/colors/data/dtos/color_group_details_dto.dart';
import 'package:vaps_erp/features/products/data/dto/filters_request.dart';

final colorGroupDetailsServiceProvider =
    Provider.autoDispose<ColorGroupDetailsService>(
      (ref) => ColorGroupDetailsService(ref.read(restClientProvider)),
      name: 'colorGroupDetailsServiceProvider',
    );

class ColorGroupDetailsService {
  final RestClient _client;
  const ColorGroupDetailsService(this._client);

  static const String colorPath = '/api/color-group-details';

  Future<PaginatedDataDto<ColorGroupDetailsDtoOld>> getColorGroupsDetails(
    FiltersRequest request, {
    CancelToken? cancelToken,
  }) async {
    final RestResponse response = await _client.post<APIMap>(
      '$colorPath/list',
      data: request.toJson(),
      cancelToken: cancelToken,
    );

    return response.toPaginated(ColorGroupDetailsDtoOld.fromJson);
  }

  // TODO :getById
  Future<PaginatedDataDto<ColorGroupDetailsDtoOld>> getDetails(
    FiltersRequest request, {
    CancelToken? cancelToken,
  }) async {
    final RestResponse response = await _client.post<APIMap>(
      '$colorPath/list',
      data: request.toJson(),
      cancelToken: cancelToken,
    );

    return response.toPaginated(ColorGroupDetailsDtoOld.fromJson);
  }

  Future<ColorGroupDetailsDto> getByColorGroupId(
    IdRequest request, {
    CancelToken? cancelToken,
  }) async {
    final RestResponse response = await _client.get<APIMap>(
      '$colorPath/getByColorGroupId/${request.id}',
      cancelToken: cancelToken,
    );

    return handleRestResponse(
      response,
      (Object? json) => ColorGroupDetailsDto.fromJson(json as APIMap),
    );
  }
}
