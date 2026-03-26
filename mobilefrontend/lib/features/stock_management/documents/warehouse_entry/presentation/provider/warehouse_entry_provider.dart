import 'dart:async';

import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaps_erp/core/extensions/auto_dispose_ref_extension.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/documents/models/document_base_view_model.dart';
import 'package:vaps_erp/features/documents/models/document_request.dart';
import 'package:vaps_erp/features/documents/responsibility_center/responsibility_center_provider.dart';
import 'package:vaps_erp/features/definition_cards/presentation/groups_common_provider.dart';
import 'package:vaps_erp/features/stock_management/documents/warehouse_entry/data/warehuse_entry_repository.dart';
import 'package:vaps_erp/features/stock_management/documents/warehouse_entry/domain/warehouse_entry_vm.dart';

part 'warehouse_entry_provider.g.dart';

@riverpod
class WarehouseEntryListNotifier extends _$WarehouseEntryListNotifier
    with PagedNotifier<DocumentBaseViewModel> {
  @override
  FutureOr<PaginatedData<DocumentBaseViewModel>> build(String query) async {
    return loadData((query: query, page: 0));
  }

  @override
  FutureOr<PaginatedData<DocumentBaseViewModel>> loadData(
    QueryPageArgs args,
  ) async {
    final repo = ref.watch(warehouseEntryRepoProvider);
    final CancelToken cancelToken = ref.cancelToken();
    return repo.getList(args, cancelToken: cancelToken);
  }
}

@riverpod
class WarehouseEntryByIdNotifier extends _$WarehouseEntryByIdNotifier {
  @override
  FutureOr<WarehouseEntryHeaderDetailsVm?> build() => null;

  Future<void> getById(String id) async {
    state = const AsyncValue.loading();
    final repo = ref.watch(warehouseEntryRepoProvider);
    state = await AsyncValue.guard(() async {
      return repo.getById(id);
    });
  }
}

@riverpod
class WarehouseEntryMutationNotifier extends _$WarehouseEntryMutationNotifier {
  @override
  FutureOr<void> build() {}

  Future<void> create(DocumentHeaderRequest request) async {
    state = const AsyncValue.loading();
    final repo = ref.watch(warehouseEntryRepoProvider);
    state = await AsyncValue.guard(() async {
      await repo.create(request);
      ref.invalidate(warehouseEntryListProvider);
    });
  }

  Future<void> delete(String id) async {
    state = const AsyncValue.loading();
    final repo = ref.watch(warehouseEntryRepoProvider);

    state = await AsyncValue.guard(
      () async {
        await repo.delete(id);
        ref.invalidate(warehouseEntryListProvider);
      },
    );
  }
}
