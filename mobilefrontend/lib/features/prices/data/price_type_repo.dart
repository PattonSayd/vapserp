import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/core/services/api/helper_models/id_request.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/definition_cards/presentation/groups_common_provider.dart';
import 'package:vaps_erp/features/prices/data/dtos/price_type_dto.dart';
import 'package:vaps_erp/features/prices/data/price_type_service.dart';
import 'package:vaps_erp/features/prices/domain/price_type.dart';
import 'package:vaps_erp/features/products/data/dto/filters_request.dart';
import 'package:vaps_erp/features/warehouses/data/dtos/warehouse_request.dart';

final priceTypeRepoProvider = Provider.autoDispose<PriceTypeRepo>(
  (ref) => PriceTypeRepo(ref.watch(priceTypeServiceProvider)),
  name: 'priceTypeRepoProvider',
);

class PriceTypeRepo {
  final PriceTypeService _service;
  const PriceTypeRepo(this._service);

  Future<PaginatedData<PriceType>> getPriceTypes(
    QueryPageArgs args, {
    bool? excludedFormula,
    CancelToken? cancelToken,
  }) async {
    final request = FiltersRequest.search(
      page: args.page,
      filters: [
        ?F.col('name').like(args.query),
        if (excludedFormula == true)
          ?F.col('calculationType').notIn(args.query),
      ],
    );

    final PaginatedDataDto<PriceTypeDto> response = await _service
        .getPriceTypes(
          request,
          cancelToken: cancelToken,
        );

    return response.toEntity;
  }

  Future<PriceType> getById(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final PriceTypeDto response = await _service.getById(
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
