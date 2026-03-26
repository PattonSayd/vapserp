import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/features/documents/count_per_warehouse/domain/count_per_warehouse.dart';
import 'package:vaps_erp/features/documents/count_per_warehouse/data/count_per_warehouse_param.dart';
import 'package:vaps_erp/features/documents/count_per_warehouse/data/count_per_warehouse_service.dart';

final countPerWarehouseRepoProvider =
    Provider.autoDispose<CountPerWarehouseRepository>(
      (ref) => CountPerWarehouseRepository(
        ref.watch(countPerWarehouseServiceProvider),
      ),
      name: 'countPerWarehouseRepositoryProvider',
    );

class CountPerWarehouseRepository {
  final CountPerWarehouseService _service;
  const CountPerWarehouseRepository(this._service);

  Future<List<CountPerWarehouse>> getColorCounts(
    CountPerWarehouseParam param, {
    CancelToken? cancelToken,
  }) async {
    final response = await _service.getColorCounts(
      param: param,
      cancelToken: cancelToken,
    );

    return response.map((e) => e.toEntity).toList();
  }

  Future<List<CountPerWarehouse>> getSizeCounts(
    CountPerWarehouseParam param, {
    CancelToken? cancelToken,
  }) async {
    final response = await _service.getSizeCounts(
      param: param,
      cancelToken: cancelToken,
    );

    return response.map((e) => e.toEntity).toList();
  }

  Future<List<ColorSizePerWarehouse>> getColorSizeCounts(
    CountPerWarehouseParam param, {
    CancelToken? cancelToken,
  }) async {
    final response = await _service.getColorSizeCounts(
      param: param,
      cancelToken: cancelToken,
    );

    return response.map((e) => e.toEntity).toList();
  }
}
