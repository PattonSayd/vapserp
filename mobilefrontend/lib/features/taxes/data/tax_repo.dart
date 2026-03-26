import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/core/services/api/helper_models/id_request.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/definition_cards/presentation/groups_common_provider.dart';
import 'package:vaps_erp/features/products/data/dto/filters_request.dart';
import 'package:vaps_erp/features/taxes/data/tax_service.dart';
import 'package:vaps_erp/features/taxes/domain/tax.dart';

final taxRepoProvider = Provider.autoDispose<TaxRepo>(
  (ref) => TaxRepo(
    ref.watch(taxServiceProvider),
  ),
  name: 'taxRepoProvider',
);

class TaxRepo {
  final TaxService _service;
  const TaxRepo(this._service);

  Future<PaginatedData<TaxBo>> getTaxes(
    QueryPageArgs args, {
    CancelToken? cancelToken,
  }) async {
    final request = FiltersRequest.search(
      page: args.page,
      filters: [
        ?F.col('name').like(args.query),
      ],
    );

    final response = await _service.getTaxes(
      request,
      cancelToken: cancelToken,
    );

    return response.toEntity;
  }

  Future<TaxBo> getById(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final response = await _service.getById(
      IdRequest(id: id),
      cancelToken: cancelToken,
    );

    return response.toEntity;
  }
}
