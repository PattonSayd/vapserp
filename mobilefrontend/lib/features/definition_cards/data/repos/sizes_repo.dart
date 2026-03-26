import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/definition_cards/data/services/sizes_service.dart';
import 'package:vaps_erp/features/definition_cards/presentation/groups_common_provider.dart';
import 'package:vaps_erp/features/products/data/dto/filters_request.dart';

final sizesRepoProvider = Provider.autoDispose<SizesRepo>(
  (ref) => SizesRepo(
    ref.watch(sizesServiceProvider),
  ),
  name: 'sizesRepoProvider',
);

class SizesRepo {
  final SizesService _service;
  const SizesRepo(this._service);

  Future<PaginatedData<NameRef>> getSizes(
    QueryPageArgs args, {
    CancelToken? cancelToken,
  }) async {
    final request = FiltersRequest.searchOr(
      page: args.page,
      filters: [
        ?F.col('name').like(args.query),
      ],
    );

    final PaginatedDataDto<NameRefDto> colors = await _service.getSizes(
      request,
      cancelToken: cancelToken,
    );

    return colors.toEntity;
  }
}
