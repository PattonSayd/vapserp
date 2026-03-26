import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/documents/batch_number/data/batch_service.dart';
import 'package:vaps_erp/features/documents/batch_number/domain/batch_number.dart';
import 'package:vaps_erp/features/definition_cards/presentation/groups_common_provider.dart';
import 'package:vaps_erp/features/products/data/dto/filters_request.dart';

final batchRepositoryProvider = Provider.autoDispose<BatchRepository>(
  (ref) => BatchRepository(ref.watch(batchServiceProvider)),
  name: 'batchRepositoryProvider',
);

class BatchRepository {
  final BatchService _service;
  const BatchRepository(this._service);

  Future<PaginatedData<BatchNumber>> getBatchNumbers(
    QueryPageArgs args, {
    CancelToken? cancelToken,
  }) async {
    final request = FiltersRequest.search(
      page: args.page,
      filters: [
        ?F.col('code').like(args.query),
      ],
    );

    final response = await _service.getBatchNumbers(
      request,
      cancelToken: cancelToken,
    );

    return response.toEntity;
  }
}
