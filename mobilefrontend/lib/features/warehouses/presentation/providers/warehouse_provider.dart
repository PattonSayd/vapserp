import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaps_erp/core/extensions/auto_dispose_ref_extension.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/documents/responsibility_center/responsibility_center_provider.dart';
import 'package:vaps_erp/features/definition_cards/presentation/groups_common_provider.dart';
import 'package:vaps_erp/features/warehouses/data/dtos/warehouse_request.dart';
import 'package:vaps_erp/features/warehouses/data/warehouse_repo.dart';
import 'package:vaps_erp/features/warehouses/domain/warehouse.dart';

part 'warehouse_provider.g.dart';

@riverpod
class WarehouseNotifier extends _$WarehouseNotifier
    with PagedNotifier<Warehouse> {
  @override
  FutureOr<PaginatedData<Warehouse>> build(
    String query, {
    WarehouseType? byType,
  }) async => loadData((query: query, page: 0));

  @override
  FutureOr<PaginatedData<Warehouse>> loadData(QueryPageArgs args) async {
    final repo = ref.watch(warehouseRepoProvider);
    final cancelToken = ref.cancelToken();
    return repo.getWarehouses(
      args,
      filterByType: byType,
      cancelToken: cancelToken,
    );
  }
}

@riverpod
class WarehouseMutation extends _$WarehouseMutation {
  WarehouseRepo get _repo => ref.watch(warehouseRepoProvider);

  @override
  FutureOr<void> build() {}

  Future<void> create(WarehouseRequest request) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await _repo.create(request);
      ref.invalidate(warehouseProvider);
    });
  }

  Future<void> delete(String id) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () async {
        await _repo.delete(id);
        ref.invalidate(warehouseProvider);
      },
    );
  }
}
