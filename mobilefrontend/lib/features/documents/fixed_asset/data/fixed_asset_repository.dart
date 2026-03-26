import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/definition_cards/presentation/groups_common_provider.dart';
import 'package:vaps_erp/features/documents/fixed_asset/data/fixed_asset_service.dart';
import 'package:vaps_erp/features/documents/fixed_asset/domain/fixed_asset_vm.dart';
import 'package:vaps_erp/features/products/data/dto/filters_request.dart';

final fixedAssetRepositoryProvider = Provider.autoDispose<FixedAssetRepository>(
  (ref) => FixedAssetRepository(ref.watch(fixedAssetServiceProvider)),
  name: 'fixedAssetRepositoryProvider',
);

class FixedAssetRepository {
  final FixedAssetService _service;
  const FixedAssetRepository(this._service);

  Future<PaginatedData<FixedAssetVm>> getList(
    QueryPageArgs args, {
    CancelToken? cancelToken,
  }) async {
    final request = FiltersRequest.search(
      page: args.page,
      filters: [
        ?F.col('name').like(args.query),
        ?F.col('code').like(args.query),
      ],
    );

    final response = await _service.getList(
      request,
      cancelToken: cancelToken,
    );

    return response.toEntity;
  }
}
