import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/core/services/api/helper_models/id_request.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/definition_cards/shelves/shelf_dto.dart';
import 'package:vaps_erp/features/products/data/dto/filters_request.dart';
import 'package:vaps_erp/features/shelves/data/shelf_service.dart';

final shelfRepoProvider = Provider.autoDispose<ShelfRepo>(
  (ref) => ShelfRepo(
    ref.watch(shelfServiceProvider),
  ),
  name: 'shelfRepoProvider',
);

class ShelfRepo {
  final ShelfService _service;
  const ShelfRepo(this._service);

  Future<PaginatedData<Shelf>> getShelves(
    ({String query, int page}) args, {
    CancelToken? cancelToken,
  }) async {
    final request = FiltersRequest.search(
      page: args.page,
      filters: [
        ?F.col('name').like(args.query),
      ],
    );

    final response = await _service.getShelves(
      request,
      cancelToken: cancelToken,
    );

    return response.toEntity;
  }

  Future<Shelf> getById(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final ShelfDto response = await _service.getById(
      IdRequest(id: id),
      cancelToken: cancelToken,
    );

    return response.toEntity;
  }

  Future<void> create(
    ShelfRequest request, {
    CancelToken? cancelToken,
  }) async {
    await _service.create(request, cancelToken: cancelToken);
  }

  Future<void> delete(
    String id, {
    CancelToken? cancelToken,
  }) async {
    await _service.delete(IdRequest(id: id), cancelToken: cancelToken);
  }
}
