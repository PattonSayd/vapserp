import 'dart:async';

import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaps_erp/core/extensions/auto_dispose_ref_extension.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/documents/models/document_request.dart';
import 'package:vaps_erp/features/documents/responsibility_center/responsibility_center_provider.dart';
import 'package:vaps_erp/features/definition_cards/presentation/groups_common_provider.dart';
import 'package:vaps_erp/features/stock_management/documents/inter_warehouse_transfer/data/inter_warehouse_transfer_repository.dart';
import 'package:vaps_erp/features/stock_management/documents/inter_warehouse_transfer/domain/inter_warehouse_transfer_vm.dart';

part 'inter_warehouse_transfer_provider.g.dart';

@riverpod
class InterWarehouseTransferListNotifier
    extends _$InterWarehouseTransferListNotifier
    with PagedNotifier<InterWarehouseTransferListItemVm> {
  @override
  FutureOr<PaginatedData<InterWarehouseTransferListItemVm>> build(
    String query,
  ) async {
    return loadData((query: query, page: 0));
  }

  @override
  FutureOr<PaginatedData<InterWarehouseTransferListItemVm>> loadData(
    QueryPageArgs args,
  ) async {
    final repo = ref.watch(interWarehouseTransferRepoProvider);
    final CancelToken cancelToken = ref.cancelToken();
    return repo.getList(args, cancelToken: cancelToken);
  }
}

@riverpod
class InterWarehouseTransferByIdNotifier
    extends _$InterWarehouseTransferByIdNotifier {
  @override
  FutureOr<InterWarehouseTransferHeaderDetailsVm?> build() => null;

  Future<void> getById(String id) async {
    state = const AsyncValue.loading();
    final repo = ref.watch(interWarehouseTransferRepoProvider);
    state = await AsyncValue.guard(() async {
      return repo.getById(id);
    });
  }
}

@riverpod
class InterWarehouseTransferMutationNotifier
    extends _$InterWarehouseTransferMutationNotifier {
  @override
  FutureOr<void> build() {}

  Future<void> create(DocumentHeaderRequest request) async {
    state = const AsyncValue.loading();
    final repo = ref.watch(interWarehouseTransferRepoProvider);
    state = await AsyncValue.guard(() async {
      await repo.create(request);
      ref.invalidate(interWarehouseTransferListProvider);
    });
  }

  Future<void> delete(String id) async {
    state = const AsyncValue.loading();
    final repo = ref.watch(interWarehouseTransferRepoProvider);

    state = await AsyncValue.guard(
      () async {
        await repo.delete(id);
        ref.invalidate(interWarehouseTransferListProvider);
      },
    );
  }
}
