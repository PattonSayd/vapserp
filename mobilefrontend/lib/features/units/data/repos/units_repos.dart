import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/core/services/api/helper_models/id_request.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/products/data/dto/filters_request.dart';
import 'package:vaps_erp/features/units/data/dtos/unit_dto.dart';
import 'package:vaps_erp/features/units/data/dtos/unit_request.dart';
import 'package:vaps_erp/features/units/data/services/units_service.dart';
import 'package:vaps_erp/features/units/domain/unit.dart';

final unitsRepoProvider = Provider.autoDispose<UnitsRepo>(
  (ref) => UnitsRepo(
    ref.watch(unitsServiceProvider),
  ),
  name: 'unitsRepoProvider',
);

class UnitsRepo {
  final UnitsService _service;
  const UnitsRepo(this._service);

  Future<PaginatedData<Unit>> getUnits(
    ({String query, int page}) args, {
    CancelToken? cancelToken,
  }) async {
    final request = FiltersRequest.search(
      page: args.page,
      filters: [
        ?F.col('code').like(args.query),
      ],
    );

    final PaginatedDataDto<UnitDto> response = await _service.getUnits(
      request,
      cancelToken: cancelToken,
    );

    return response.toEntity;
  }

  Future<Unit> getById(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final UnitDto response = await _service.getById(
      IdRequest(id: id),
      cancelToken: cancelToken,
    );

    return response.toEntity;
  }

  Future<void> create(
    String code,
    int unitType, {
    CancelToken? cancelToken,
  }) async {
    final request = UnitRequest(
      code: code,
      unitType: unitType,
    );
    await _service.create(request, cancelToken: cancelToken);
  }

  Future<void> delete(
    String id, {
    CancelToken? cancelToken,
  }) async {
    await _service.delete(IdRequest(id: id), cancelToken: cancelToken);
  }
}
