import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/core/services/api/extensions/response_extension.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/core/services/api/rest_client.dart';
import 'package:vaps_erp/core/utils/type_cast.dart';
import 'package:vaps_erp/features/products/data/dto/filters_request.dart';

final colorGroupServiceProvider = Provider.autoDispose<ColorGroupService>(
  (ref) => ColorGroupService(ref.read(restClientProvider)),
  name: 'colorGroupServiceProvider',
);

class ColorGroupService {
  final RestClient _client;
  const ColorGroupService(this._client);

  static const String path = '/api/color-group';

  AsyncPaginated<NameRefDto> getGroups(
    FiltersRequest request, {
    CancelToken? cancelToken,
  }) async {
    final RestResponse response = await _client.post<APIMap>(
      '$path/list',
      data: request.toJson(),
      cancelToken: cancelToken,
    );

    return response.toPaginated<NameRefDto>(NameRefDto.fromJson);
  }

  // Future<void> create(
  //   ColorRequest request, {
  //   CancelToken? cancelToken,
  // }) async {
  //   final RestResponse response = await _client.post<APIMap>(
  //     path,
  //     data: request.toJson(),
  //     cancelToken: cancelToken,
  //   );

  //   // Для обработки error payload в response
  //   handleRestResponse(response, (_) {});
  // }

  // Future<void> delete(
  //   IdRequest request, {
  //   CancelToken? cancelToken,
  // }) async {
  //   final RestResponse response = await _client.delete<APIMap>(
  //     '$path/${request.id}',
  //     cancelToken: cancelToken,
  //   );

  //   // Для обработки error payload в response
  //   handleRestResponse(response, (Object? json) {});
  // }
}
