import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/services/api/helper_models/id_request.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/barcodes/data/dtos/barcode_dto.dart';
import 'package:vaps_erp/features/barcodes/data/dtos/barcode_request.dart';
import 'package:vaps_erp/features/barcodes/data/dtos/barcode_unit_dto.dart';
import 'package:vaps_erp/features/barcodes/data/services/barcodes_service.dart';
import 'package:vaps_erp/features/barcodes/domain/barcode.dart';
import 'package:vaps_erp/features/definition_cards/presentation/groups_common_provider.dart';
import 'package:vaps_erp/features/products/data/dto/filters_request.dart';
import 'package:vaps_erp/features/products/data/dto/product_short_dto.dart';
import 'package:vaps_erp/features/products/domain/entities/product_short.dart';

final barcodesRepoProvider = Provider.autoDispose<BarcodesRepo>(
  (ref) => BarcodesRepo(
    ref.watch(barcodesServiceProvider),
  ),
  name: 'barcodesRepoProvider',
);

class BarcodesRepo {
  final BarcodesService _service;
  const BarcodesRepo(this._service);

  Future<PaginatedData<Barcode>> getBarcodes(
    QueryPageArgs args, {
    CancelToken? cancelToken,
  }) async {
    final request = FiltersRequest.search(
      page: args.page,
      filters: [
        ?F.col('barcode').like(args.query),
      ],
    );

    final PaginatedDataDto<BarcodeDto> response = await _service.getBarcodes(
      request,
      cancelToken: cancelToken,
    );

    return response.toEntity;
  }

  Future<bool> hasBarcode(
    String query, {
    CancelToken? cancelToken,
  }) async {
    final request = FiltersRequest.search(
      filters: [
        ?F.col('barcode').inOp(query),
      ],
    );

    final bool response = await _service.hasBarcode(
      request,
      cancelToken: cancelToken,
    );

    return response;
  }

  @Deprecated('Use getProducts in `ProductsRepo` instead')
  Future<PaginatedData<ProductShort>> getStocks(
    ({String query, int page}) args, {
    CancelToken? cancelToken,
  }) async {
    final request = FiltersRequest.searchOr(
      page: args.page,
      filters: [
        ?F.col(ProductShort.nameKey).like(args.query),
        ?F.col(ProductShort.codeKey).like(args.query),
      ],
    );

    final PaginatedDataDto<ProductShortDto> response = await _service.getStocks(
      request,
      cancelToken: cancelToken,
    );

    return response.toEntity;
  }

  Future<PaginatedData<NameRef>> getUnits(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final request = FiltersRequest.search(
      filters: [
        ?F.col('stock.id').inOp(id),
      ],
    );
    final PaginatedDataDto<BarcodeUnitDto> response = await _service.getUnits(
      request,
      cancelToken: cancelToken,
    );

    return response.toEntity;
  }

  Future<Barcode> getById(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final BarcodeDto response = await _service.getById(
      IdRequest(id: id),
      cancelToken: cancelToken,
    );

    return response.toEntity;
  }

  Future<void> create(
    BarcodeRequest request, {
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
