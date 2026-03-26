import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/core/services/api/extensions/response_extension.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/core/services/api/rest_client.dart';
import 'package:vaps_erp/core/utils/type_cast.dart';
import 'package:vaps_erp/features/documents/fixed_asset/data/fixed_asset_dto.dart';
import 'package:vaps_erp/features/products/data/dto/filters_request.dart';

final fixedAssetServiceProvider = Provider.autoDispose<FixedAssetService>(
  (ref) => FixedAssetService(ref.read(restClientProvider)),
  name: 'fixedAssetServiceProvider',
);

class FixedAssetService {
  final RestClient _client;

  const FixedAssetService(this._client);
  static const String path = '/api/purchasing/fixed-asset';

  AsyncPaginated<FixedAssetDto> getList(
    FiltersRequest request, {
    CancelToken? cancelToken,
  }) async {
    final RestResponse response = await _client.post<APIMap>(
      '$path/list',
      data: request.toJson(),
      cancelToken: cancelToken,
    );

    return response.toPaginated<FixedAssetDto>(FixedAssetDto.fromJson);
  }
}
