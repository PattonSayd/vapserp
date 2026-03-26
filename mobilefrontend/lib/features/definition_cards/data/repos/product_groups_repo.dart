import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/definition_cards/data/dtos/product_group_request.dart';
import 'package:vaps_erp/features/definition_cards/data/services/product_groups_service.dart';
import 'package:vaps_erp/features/definition_cards/presentation/groups_common_provider.dart';
import 'package:vaps_erp/features/products/data/dto/filters_request.dart';

final productGroupsRepoProvider = Provider.autoDispose<ProductGroupsRepo>(
  (ref) => ProductGroupsRepo(
    ref.watch(productGroupsServiceProvider),
  ),
  name: 'productGroupsRepoProvider',
);

class ProductGroupsRepo {
  final ProductGroupsService _service;
  const ProductGroupsRepo(this._service);

  Future<PaginatedData<NameRef>> _getGroups(
    FiltersRequest request, {
    CancelToken? cancelToken,
    required String path,
  }) async {
    final groups = await _service.getGroups(
      request,
      path: path,
      cancelToken: cancelToken,
    );
    return groups.toEntity;
  }

  Future<PaginatedData<NameRef>> getGroups(
    QueryPageArgs args, {
    required String path,
    CancelToken? cancelToken,
  }) async {
    final request = FiltersRequest.search(
      page: args.page,
      filters: [?F.col('name').like(args.query)],
    );

    return _getGroups(request, path: path);
  }

  Future<PaginatedData<NameRef>> getSubgroups(
    QueryPageArgs args, {
    String? id,
    CancelToken? cancelToken,
  }) async {
    final request = FiltersRequest.search(
      page: args.page,
      filters: [
        ?F.col('name').like(args.query),
        ?F.col('mainGroup.id').inOp(id),
      ],
    );

    return _getGroups(request, path: ProductGroupsService.subgroup);
  }

  Future<void> createGroup(
    StockGroupCardsRequest request, {
    required String path,
    CancelToken? cancelToken,
  }) async {
    await _service.createGroup(request, path: path);
  }

  Future<void> deleteGroup(
    StockGroupCardsRequest request, {
    required String path,
    CancelToken? cancelToken,
  }) async {
    await _service.deleteGroup(request, path: path);
  }
}
