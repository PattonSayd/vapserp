import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/core/services/api/helper_models/id_request.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/colors/data/dtos/color_dto.dart';
import 'package:vaps_erp/features/colors/data/dtos/color_request.dart';
import 'package:vaps_erp/features/colors/data/services/color_service.dart';
import 'package:vaps_erp/features/colors/domain/color_entity.dart';
import 'package:vaps_erp/features/definition_cards/presentation/groups_common_provider.dart';
import 'package:vaps_erp/features/products/data/dto/filters_request.dart';

final colorRepoProvider = Provider.autoDispose<ColorRepository>(
  (ref) => ColorRepository(ref.watch(colorServiceProvider)),
  name: 'colorRepoProvider',
);

class ColorRepository {
  final ColorService _service;
  const ColorRepository(this._service);

  Future<PaginatedData<ColorEntity>> getColors(
    QueryPageArgs args, {
    CancelToken? cancelToken,
  }) async {
    final request = FiltersRequest.searchOr(
      page: args.page,
      filters: [
        ?F.col('name').like(args.query),
        ?F.col('hexCode').like(args.query),
      ],
    );

    final PaginatedDataDto<ColorDto> colors = await _service.getColors(
      request,
      cancelToken: cancelToken,
    );

    return colors.toEntity;
  }

  Future<void> create(
    ColorRequest request, {
    CancelToken? cancelToken,
  }) async {
    await _service.create(request);
  }

  Future<void> delete(
    String id, {
    CancelToken? cancelToken,
  }) async {
    await _service.delete(IdRequest(id: id), cancelToken: cancelToken);
  }
}
