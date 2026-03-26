import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/core/services/api/extensions/response_extension.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/core/services/api/rest_client.dart';
import 'package:vaps_erp/core/utils/type_cast.dart';
import 'package:vaps_erp/features/documents/batch_number/data/batch_number_dto.dart';
import 'package:vaps_erp/features/products/data/dto/filters_request.dart';

final batchServiceProvider = Provider.autoDispose<BatchService>(
  (ref) => BatchService(ref.read(restClientProvider)),
  name: 'batchServiceProvider',
);

class BatchService {
  final RestClient _client;

  const BatchService(this._client);
  static const String path = '/api/batch';

  AsyncPaginated<BatchNumberDto> getBatchNumbers(
    FiltersRequest request, {
    CancelToken? cancelToken,
  }) async {
    final RestResponse response = await _client.post<APIMap>(
      '$path/list',
      data: request.toJson(),
      cancelToken: cancelToken,
    );

    return response.toPaginated<BatchNumberDto>(BatchNumberDto.fromJson);
  }
}
