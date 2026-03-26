import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/core/services/api/helper_models/id_request.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/definition_cards/data/dtos/product_group_request.dart';
import 'package:vaps_erp/features/definition_cards/presentation/groups_common_provider.dart';
import 'package:vaps_erp/features/definition_cards/subgroups/subgroup_cards_dto.dart';
import 'package:vaps_erp/features/definition_cards/subgroups/subgroup_cards_service.dart';
import 'package:vaps_erp/features/products/data/dto/filters_request.dart';

final subgroupCardsRepoProvider = Provider.autoDispose<SubgroupCardsRepo>(
  (ref) => SubgroupCardsRepo(
    ref.watch(subgroupCardsServiceProvider),
  ),
  name: 'subgroupCardsRepoProvider',
);

class SubgroupCardsRepo {
  final SubgroupCardsService _service;
  const SubgroupCardsRepo(this._service);

  Future<PaginatedData<SubgroupCards>> getGroups(
    QueryPageArgs args, {
    String? filters,
    CancelToken? cancelToken,
  }) async {
    final request = FiltersRequest.search(
      page: args.page,
      filters: [
        ?F.col('name').like(args.query),
        ?F.col('mainGroup.id').inOp(filters),
      ],
    );

    final groups = await _service.getGroups(
      request,
      cancelToken: cancelToken,
    );

    return groups.toEntity;
  }

  Future<void> create(
    SubgroupCards param, {
    CancelToken? cancelToken,
  }) async {
    final request = SubgroupCardsDto.fromEntity(param);
    await _service.create(request);
  }

  Future<void> patch(
    SubgroupCards param, {
    CancelToken? cancelToken,
  }) async {
    final request = SubgroupCardsDto.fromEntity(param);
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
