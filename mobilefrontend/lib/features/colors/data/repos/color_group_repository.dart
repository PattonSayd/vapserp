import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/colors/data/services/color_group_service.dart';
import 'package:vaps_erp/features/definition_cards/presentation/groups_common_provider.dart';
import 'package:vaps_erp/features/products/data/dto/filters_request.dart';

final colorGroupRepoProvider = Provider.autoDispose<ColorGroupRepository>(
  (ref) => ColorGroupRepository(ref.watch(colorGroupServiceProvider)),
  name: 'colorGroupRepoProvider',
);

class ColorGroupRepository {
  final ColorGroupService _service;
  const ColorGroupRepository(this._service);

  Future<PaginatedData<NameRef>> getGroups(
    QueryPageArgs args, {
    CancelToken? cancelToken,
  }) async {
    final request = FiltersRequest.searchOr(
      page: args.page,
      filters: [
        ?F.col('name').like(args.query),
      ],
    );

    final PaginatedDataDto<NameRefDto> colors = await _service.getGroups(
      request,
      cancelToken: cancelToken,
    );

    return colors.toEntity;
  }

  // Future<void> create(
  //   ColorRequest request, {
  //   CancelToken? cancelToken,
  // }) async {
  //   await _service.create(request);
  // }

  // Future<void> delete(
  //   String id, {
  //   CancelToken? cancelToken,
  // }) async {
  //   await _service.delete(IdRequest(id: id), cancelToken: cancelToken);
  // }
}
