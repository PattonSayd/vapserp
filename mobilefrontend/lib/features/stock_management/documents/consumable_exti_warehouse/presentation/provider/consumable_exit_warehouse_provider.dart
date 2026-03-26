import 'dart:async';

import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaps_erp/core/extensions/auto_dispose_ref_extension.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/documents/models/document_base_view_model.dart';
import 'package:vaps_erp/features/documents/models/document_request.dart';
import 'package:vaps_erp/features/documents/responsibility_center/responsibility_center_provider.dart';
import 'package:vaps_erp/features/definition_cards/presentation/groups_common_provider.dart';
import 'package:vaps_erp/features/stock_management/documents/consumable_exti_warehouse/data/consumable_exit_warehouse_repository.dart';
import 'package:vaps_erp/features/stock_management/documents/count_exit_warehouse/domain/count_exit_warehouse_vm.dart';

part 'consumable_exit_warehouse_provider.g.dart';

@riverpod
class ConsumableExitWarehouseListNotifier
    extends _$ConsumableExitWarehouseListNotifier
    with PagedNotifier<DocumentBaseViewModel> {
  @override
  FutureOr<PaginatedData<DocumentBaseViewModel>> build(String query) async {
    return loadData((query: query, page: 0));
  }

  @override
  FutureOr<PaginatedData<DocumentBaseViewModel>> loadData(
    QueryPageArgs args,
  ) async {
    final repo = ref.watch(consumableExitWarehouseRepoProvider);
    final CancelToken cancelToken = ref.cancelToken();
    return repo.getList(args, cancelToken: cancelToken);
  }
}

@riverpod
class ConsumableExitWarehouseByIdNotifier
    extends _$ConsumableExitWarehouseByIdNotifier {
  @override
  FutureOr<CountExitWarehouseHeaderDetailsVm?> build() => null;

  Future<void> getById(String id) async {
    state = const AsyncValue.loading();
    final repo = ref.watch(consumableExitWarehouseRepoProvider);
    state = await AsyncValue.guard(() async {
      return repo.getById(id);
    });
  }
}

@riverpod
class ConsumableExitWarehouseMutationNotifier
    extends _$ConsumableExitWarehouseMutationNotifier {
  @override
  FutureOr<void> build() {}

  Future<void> create(DocumentHeaderRequest request) async {
    state = const AsyncValue.loading();
    final repo = ref.watch(consumableExitWarehouseRepoProvider);
    state = await AsyncValue.guard(() async {
      await repo.create(request);
      ref.invalidate(consumableExitWarehouseListProvider);
    });
  }

  Future<void> delete(String id) async {
    state = const AsyncValue.loading();
    final repo = ref.watch(consumableExitWarehouseRepoProvider);

    state = await AsyncValue.guard(
      () async {
        await repo.delete(id);
        ref.invalidate(consumableExitWarehouseListProvider);
      },
    );
  }
}
