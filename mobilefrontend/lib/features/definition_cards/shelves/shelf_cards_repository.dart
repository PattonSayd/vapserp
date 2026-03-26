import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/core/services/api/helper_models/id_request.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/definition_cards/presentation/groups_common_provider.dart';
import 'package:vaps_erp/features/definition_cards/shelves/shelf_cards_service.dart';
import 'package:vaps_erp/features/definition_cards/shelves/shelf_dto.dart';
import 'package:vaps_erp/features/products/data/dto/filters_request.dart';

final shelfCardsRepoProvider = Provider.autoDispose<ShelfCardsRepo>(
  (ref) => ShelfCardsRepo(
    ref.watch(shelfCardsServiceProvider),
  ),
  name: 'shelfCardsRepoProvider',
);

class ShelfCardsRepo {
  final ShelfCardsService _service;
  const ShelfCardsRepo(this._service);

  Future<PaginatedData<Shelf>> getShelves(
    QueryPageArgs args, {
    CancelToken? cancelToken,
  }) async {
    final request = FiltersRequest.search(
      page: args.page,
      filters: [
        ?F.col('name').like(args.query),
      ],
    );

    final shelves = await _service.getShelves(
      request,
      cancelToken: cancelToken,
    );

    return shelves.toEntity;
  }

  Future<void> create(
    ShelfRequest request, {
    CancelToken? cancelToken,
  }) async {
    await _service.create(request);
  }

  Future<void> patch(
    ShelfRequest request, {
    CancelToken? cancelToken,
  }) async {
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
