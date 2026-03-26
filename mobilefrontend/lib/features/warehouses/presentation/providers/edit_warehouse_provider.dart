import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/features/warehouses/data/dtos/warehouse_request.dart';
import 'package:vaps_erp/features/warehouses/data/warehouse_repo.dart';
import 'package:vaps_erp/features/warehouses/presentation/providers/get_warehouse_provider.dart';

final editWarehouseProvider =
    AsyncNotifierProvider.autoDispose<EditWarehouseNotifier, void>(
      EditWarehouseNotifier.new,
      name: 'editWarehouseProvider',
    );

class EditWarehouseNotifier extends AsyncNotifier<void> {
  WarehouseRepo get repo => ref.watch(warehouseRepoProvider);

  @override
  FutureOr<void> build() {}

  Future<void> create(WarehouseRequest request) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await repo.create(request);
      ref.invalidate(getWarehousesProvider);
    });
  }

  Future<void> delete(String id) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () async {
        await repo.delete(id);
        ref.invalidate(getWarehousesProvider);
      },
    );
  }
}
