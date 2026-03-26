import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/core/services/api/extensions/response_extension.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/core/services/api/rest_client.dart';
import 'package:vaps_erp/core/utils/type_cast.dart';
import 'package:vaps_erp/features/products/data/dto/filters_request.dart';

final sizesServiceProvider = Provider.autoDispose<SizesService>(
  (ref) => SizesService(ref.read(restClientProvider)),
  name: 'sizesServiceProvider',
);

class SizesService {
  final RestClient _client;
  const SizesService(this._client);

  static const String sizePath = '/api/stock/size';

  AsyncPaginated<NameRefDto> getSizes(
    FiltersRequest request, {
    CancelToken? cancelToken,
  }) async {
    final RestResponse response = await _client.post<APIMap>(
      '$sizePath/list',
      data: request.toJson(),
      cancelToken: cancelToken,
    );

    return response.toPaginated<NameRefDto>(NameRefDto.fromJson);
  }
}
