import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/documents/store_branch/data/store_branch_service.dart';
import 'package:vaps_erp/features/documents/store_branch/domain/store_branch.dart';
import 'package:vaps_erp/features/definition_cards/presentation/groups_common_provider.dart';
import 'package:vaps_erp/features/products/data/dto/filters_request.dart';

final storeBranchRepositoryProvider =
    Provider.autoDispose<StoreBranchRepository>(
      (ref) => StoreBranchRepository(ref.watch(storeBranchServiceProvider)),
      name: 'storeBranchRepositoryProvider',
    );

class StoreBranchRepository {
  final StoreBranchService _service;
  const StoreBranchRepository(this._service);

  Future<PaginatedData<StoreBranch>> getStoreBranches(
    QueryPageArgs args, {
    String? id,
    CancelToken? cancelToken,
  }) async {
    final request = FiltersRequest.search(
      page: args.page,
      filters: [
        ?F.col('name').like(args.query),
        ?F.col('customer.id').eq(id),
      ],
    );

    final response = await _service.getStoreBranches(
      request,
      cancelToken: cancelToken,
    );

    return response.toEntity;
  }
}
