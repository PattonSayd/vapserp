import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/core/services/api/helper_models/id_request.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/colors/data/dtos/color_group_details_dto.dart';
import 'package:vaps_erp/features/colors/data/services/color_group_details_service.dart';
import 'package:vaps_erp/features/definition_cards/domain/color_group_details.dart';
import 'package:vaps_erp/features/definition_cards/presentation/groups_common_provider.dart';
import 'package:vaps_erp/features/products/data/dto/filters_request.dart';

final colorGroupDetailsRepoProvider =
    Provider.autoDispose<ColorGroupDetailsRepository>(
      (ref) => ColorGroupDetailsRepository(
        ref.watch(colorGroupDetailsServiceProvider),
      ),
      name: 'colorGroupDetailsRepoProvider',
    );

class ColorGroupDetailsRepository {
  final ColorGroupDetailsService _service;
  const ColorGroupDetailsRepository(this._service);

  Future<PaginatedData<ColorGroupDetailsOld>> getColorGroupDetails(
    QueryPageArgs args, {
    CancelToken? cancelToken,
  }) async {
    final request = FiltersRequest.searchOr(
      filters: [
        // if (groupColorId != null) FilterColumn.byColorGroupId(groupColorId),
      ],
    );

    final PaginatedDataDto<ColorGroupDetailsDtoOld> colors = await _service
        .getColorGroupsDetails(request, cancelToken: cancelToken);

    return colors.toEntity;
  }

  // TODO getById
  Future<PaginatedData<ColorGroupDetailsOld>> getDetails(
    String? groupColorId, {
    CancelToken? cancelToken,
  }) async {
    final request = FiltersRequest.searchOr(
      filters: [
        // если groupColorId == null, то получаем все группы цветов
        ?F.col('colorGroup.id').inOp(groupColorId),
      ],
    );

    final PaginatedDataDto<ColorGroupDetailsDtoOld> colors = await _service
        .getDetails(request, cancelToken: cancelToken);

    return colors.toEntity;
  }

  Future<ColorGroupDetails> getByColorGroupId(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final response = await _service.getByColorGroupId(
      IdRequest(id: id),
      cancelToken: cancelToken,
    );

    return response.toEntity;
  }
}
