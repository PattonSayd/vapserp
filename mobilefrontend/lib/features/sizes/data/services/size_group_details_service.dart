import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/core/services/api/extensions/response_extension.dart';
import 'package:vaps_erp/core/services/api/helper_models/handle_rest_response.dart';
import 'package:vaps_erp/core/services/api/helper_models/id_request.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/core/services/api/rest_client.dart';
import 'package:vaps_erp/core/utils/type_cast.dart';
import 'package:vaps_erp/features/products/data/dto/filters_request.dart';
import 'package:vaps_erp/features/sizes/data/dtos/size_group_details_dto.dart';
import 'package:vaps_erp/features/sizes/presentation/size_group_details_provider.dart';

final sizeGroupDetailsServiceProvider =
    Provider.autoDispose<SizeGroupDetailsService>(
      (ref) => SizeGroupDetailsService(ref.read(restClientProvider)),
      name: 'sizeGroupDetailsServiceProvider',
    );

class SizeGroupDetailsService {
  final RestClient _client;
  const SizeGroupDetailsService(this._client);

  static const String path = '/api/stock/size-group-detail';

  AsyncPaginated<SizeGroupDetailsDto> getGroupDetails(
    FiltersRequest request, {
    CancelToken? cancelToken,
  }) async {
    final RestResponse response = await _client.post<APIMap>(
      '$path/list',
      data: request.toJson(),
      cancelToken: cancelToken,
    );

    return response.toPaginated<SizeGroupDetailsDto>(
      SizeGroupDetailsDto.fromJson,
    );
  }

  Future<SizeGroupDetailsDto> get(
    IdRequest request, {
    required DetailsQueryType type,
    CancelToken? cancelToken,
  }) async {
    final pathType = switch (type) {
      DetailsQueryType.byId => '$path/${request.id}',
      DetailsQueryType.bySizeGroupId => '$path/getBySizeGroupId/${request.id}',
    };

    final RestResponse response = await _client.get<APIMap>(
      pathType,
      cancelToken: cancelToken,
    );

    return handleRestResponse(
      response,
      (Object? json) => SizeGroupDetailsDto.fromJson(json as APIMap),
    );
  }
}
