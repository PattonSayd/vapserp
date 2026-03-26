import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaps_erp/core/error_handling/app_exception.dart'
    show CancelException;
import 'package:vaps_erp/core/extensions/auto_dispose_ref_extension.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/definition_cards/presentation/groups_common_provider.dart';
import 'package:vaps_erp/features/warehouses/data/warehouse_repo.dart';
import 'package:vaps_erp/features/warehouses/domain/warehouse.dart';
part 'get_warehouse_provider.g.dart';

@riverpod
FutureOr<PaginatedData<Warehouse>> getWarehouses(
  Ref ref,
  QueryPageArgs args, {
  WarehouseType? filterByType,
}) async {
  final repo = ref.watch(warehouseRepoProvider);
  final CancelToken cancelToken = ref.cancelToken();
  // Debouncing searches by delaying the request.
  // If the search was cancelled during this delay, the network request will
  // not be performed.
  if (args.query.isNotEmpty) {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    if (cancelToken.isCancelled) throw const CancelException();
  }
  return repo.getWarehouses(
    args,
    filterByType: filterByType,
    cancelToken: cancelToken,
  );
}

final getWarehouseByIdProvider =
    AsyncNotifierProvider.autoDispose<GetWaregouseByIdNotifier, Warehouse?>(
      GetWaregouseByIdNotifier.new,
      name: 'getWarehouseByIdProvider',
    );

class GetWaregouseByIdNotifier extends AsyncNotifier<Warehouse?> {
  @override
  Future<Warehouse>? build() => null;

  Future<void> getById(String id) async {
    state = const AsyncValue.loading();
    final repo = ref.watch(warehouseRepoProvider);

    state = await AsyncValue.guard(() async {
      return repo.getById(id);
    });
  }
}
