import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/core/services/api/extensions/response_extension.dart';
import 'package:vaps_erp/core/services/api/helper_models/handle_rest_response.dart';
import 'package:vaps_erp/core/services/api/helper_models/id_request.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/core/services/api/rest_client.dart';
import 'package:vaps_erp/core/utils/type_cast.dart';
import 'package:vaps_erp/features/products/data/dto/filters_request.dart';
import 'package:vaps_erp/features/taxes/data/tax_dto.dart';

final taxServiceProvider = Provider.autoDispose<TaxService>(
  (ref) => TaxService(ref.read(restClientProvider)),
  name: 'taxServiceProvider',
);

class TaxService {
  final RestClient _client;
  const TaxService(this._client);

  static const String path = '/api/tax';

  AsyncPaginated<TaxDto> getTaxes(
    FiltersRequest request, {
    CancelToken? cancelToken,
  }) async {
    final RestResponse response = await _client.post<APIMap>(
      '$path/list',
      data: request.toJson(),
      cancelToken: cancelToken,
    );

    return response.toPaginated<TaxDto>(TaxDto.fromJson);
  }

  Future<TaxDto> getById(
    IdRequest request, {
    CancelToken? cancelToken,
  }) async {
    final RestResponse response = await _client.get<APIMap>(
      '$path/${request.id}',
      cancelToken: cancelToken,
    );

    return handleRestResponse(
      response,
      (Object? json) => TaxDto.fromJson(json as APIMap),
    );
  }
}
