import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/services/api/helper_models/id_request.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/definition_cards/categories/category_cards_service.dart';
import 'package:vaps_erp/features/definition_cards/data/dtos/product_group_request.dart';
import 'package:vaps_erp/features/definition_cards/presentation/groups_common_provider.dart';
import 'package:vaps_erp/features/products/data/dto/filters_request.dart';

final categoryCardsRepoProvider = Provider.autoDispose<CategoryCardsRepo>(
  (ref) => CategoryCardsRepo(
    ref.watch(categoryCardsServiceProvider),
  ),
  name: 'categoryCardsRepoProvider',
);

class CategoryCardsRepo {
  final CategoryCardsService _service;
  const CategoryCardsRepo(this._service);

  Future<PaginatedData<NameRef>> getGroups(
    QueryPageArgs args, {
    CancelToken? cancelToken,
  }) async {
    final request = FiltersRequest.search(
      page: args.page,
      filters: [?F.col('name').like(args.query)],
    );

    final groups = await _service.getGroups(
      request,
      cancelToken: cancelToken,
    );

    return groups.toEntity;
  }

  Future<void> create(
    String name, {
    CancelToken? cancelToken,
  }) async {
    final request = StockGroupCardsRequest.create(name);
    await _service.create(request);
  }

  Future<void> patch(
    String id,
    String name, {
    CancelToken? cancelToken,
  }) async {
    final request = StockGroupCardsRequest.update(id, name);
    await _service.patch(request);
  }

  Future<void> delete(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final request = IdRequest(id: id);
    await _service.delete(request);
  }
}
