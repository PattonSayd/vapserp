import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/core/services/api/helper_models/id_request.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/definition_cards/presentation/groups_common_provider.dart';
import 'package:vaps_erp/features/products/data/dto/filters_request.dart';
import 'package:vaps_erp/features/warehouses/data/dtos/warehouse_dto.dart';
import 'package:vaps_erp/features/warehouses/data/dtos/warehouse_request.dart';
import 'package:vaps_erp/features/warehouses/data/warehouse_service.dart';
import 'package:vaps_erp/features/warehouses/domain/warehouse.dart';

final warehouseRepoProvider = Provider.autoDispose<WarehouseRepo>(
  (ref) => WarehouseRepo(ref.watch(warehouseServiceProvider)),
  name: 'warehouseRepoProvider',
);

class WarehouseRepo {
  final WarehouseService _service;
  const WarehouseRepo(this._service);

  Future<PaginatedData<Warehouse>> getWarehouses(
    QueryPageArgs args, {
    WarehouseType? filterByType,
    CancelToken? cancelToken,
  }) async {
    final request = FiltersRequest.search(
      page: args.page,
      filters: [
        ?F.col('name').like(args.query),
        ?F.col('type').inOp(filterByType?.code),
      ],
    );

    final PaginatedDataDto<WarehouseDto> response = await _service
        .getWarehouses(
          request,
          cancelToken: cancelToken,
        );

    return response.toEntity;
  }

  Future<Warehouse> getById(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final WarehouseDto response = await _service.getById(
      IdRequest(id: id),
      cancelToken: cancelToken,
    );

    return response.toEntity;
  }

  Future<void> create(
    WarehouseRequest request, {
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
