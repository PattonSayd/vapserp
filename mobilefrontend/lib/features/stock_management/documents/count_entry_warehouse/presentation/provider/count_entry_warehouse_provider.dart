import 'dart:async';

import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaps_erp/core/extensions/auto_dispose_ref_extension.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/documents/models/document_base_view_model.dart';
import 'package:vaps_erp/features/documents/models/document_request.dart';
import 'package:vaps_erp/features/documents/responsibility_center/responsibility_center_provider.dart';
import 'package:vaps_erp/features/definition_cards/presentation/groups_common_provider.dart';
import 'package:vaps_erp/features/stock_management/documents/count_entry_warehouse/data/count_entry_warehouse_repository.dart';
import 'package:vaps_erp/features/stock_management/documents/count_entry_warehouse/domain/count_entry_warehouse_vm.dart';

part 'count_entry_warehouse_provider.g.dart';

@riverpod
class CountEntryWarehouseListNotifier extends _$CountEntryWarehouseListNotifier
    with PagedNotifier<DocumentBaseViewModel> {
  @override
  FutureOr<PaginatedData<DocumentBaseViewModel>> build(String query) async {
    return loadData((query: query, page: 0));
  }

  @override
  FutureOr<PaginatedData<DocumentBaseViewModel>> loadData(
    QueryPageArgs args,
  ) async {
    final repo = ref.watch(countEntryWarehouseRepoProvider);
    final CancelToken cancelToken = ref.cancelToken();
    return repo.getList(args, cancelToken: cancelToken);
  }
}

@riverpod
class CountEntryWarehouseByIdNotifier
    extends _$CountEntryWarehouseByIdNotifier {
  @override
  FutureOr<CountEntryWarehouseHeaderDetailsVm?> build() => null;

  Future<void> getById(String id) async {
    state = const AsyncValue.loading();
    final repo = ref.watch(countEntryWarehouseRepoProvider);
    state = await AsyncValue.guard(() async {
      return repo.getById(id);
    });
  }
}

@riverpod
class CountEntryWarehouseMutationNotifier
    extends _$CountEntryWarehouseMutationNotifier {
  @override
  FutureOr<void> build() {}

  Future<void> create(DocumentHeaderRequest request) async {
    state = const AsyncValue.loading();
    final repo = ref.watch(countEntryWarehouseRepoProvider);
    state = await AsyncValue.guard(() async {
      await repo.create(request);
      ref.invalidate(countEntryWarehouseListProvider);
    });
  }

  Future<void> delete(String id) async {
    state = const AsyncValue.loading();
    final repo = ref.watch(countEntryWarehouseRepoProvider);

    state = await AsyncValue.guard(
      () async {
        await repo.delete(id);
        ref.invalidate(countEntryWarehouseListProvider);
      },
    );
  }
}
