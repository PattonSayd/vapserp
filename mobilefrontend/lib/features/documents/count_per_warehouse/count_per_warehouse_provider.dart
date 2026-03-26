import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaps_erp/features/documents/count_per_warehouse/data/count_per_warehouse_param.dart';
import 'package:vaps_erp/features/documents/count_per_warehouse/data/count_per_warehouse_repository.dart';
import 'package:vaps_erp/features/documents/count_per_warehouse/domain/count_per_warehouse.dart';

part 'count_per_warehouse_provider.g.dart';

@riverpod
FutureOr<List<CountPerWarehouse>> colorCountsPerWarehouse(
  Ref ref, {
  required CountPerWarehouseParam param,
}) async {
  final repo = ref.watch(countPerWarehouseRepoProvider);
  return await repo.getColorCounts(param);
}

@riverpod
FutureOr<List<CountPerWarehouse>> sizeCountsPerWarehouse(
  Ref ref, {
  required CountPerWarehouseParam param,
}) async {
  final repo = ref.watch(countPerWarehouseRepoProvider);
  return await repo.getSizeCounts(param);
}

@riverpod
FutureOr<List<ColorSizePerWarehouse>> colorSizeCountsPerWarehouse(
  Ref ref, {
  required CountPerWarehouseParam param,
}) async {
  final repo = ref.watch(countPerWarehouseRepoProvider);
  return await repo.getColorSizeCounts(param);
}
