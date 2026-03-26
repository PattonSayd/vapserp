import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/core/services/api/extensions/response_extension.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/core/services/api/rest_client.dart';
import 'package:vaps_erp/core/utils/type_cast.dart';
import 'package:vaps_erp/features/documents/store_branch/data/store_branch_dto.dart';
import 'package:vaps_erp/features/products/data/dto/filters_request.dart';

final storeBranchServiceProvider = Provider.autoDispose<StoreBranchService>(
  (ref) => StoreBranchService(ref.read(restClientProvider)),
  name: 'storeBranchServiceProvider',
);

class StoreBranchService {
  final RestClient _client;

  const StoreBranchService(this._client);
  static const String path = '/api/customer/store-branch';

  AsyncPaginated<StoreBranchDto> getStoreBranches(
    FiltersRequest request, {
    CancelToken? cancelToken,
  }) async {
    final RestResponse response = await _client.post<APIMap>(
      '$path/list',
      data: request.toJson(),
      cancelToken: cancelToken,
    );

    return response.toPaginated<StoreBranchDto>(StoreBranchDto.fromJson);
  }
}
