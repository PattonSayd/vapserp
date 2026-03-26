import 'dart:async';

import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaps_erp/core/extensions/auto_dispose_ref_extension.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/documents/models/document_request.dart';
import 'package:vaps_erp/features/documents/responsibility_center/responsibility_center_provider.dart';
import 'package:vaps_erp/features/definition_cards/presentation/groups_common_provider.dart';
import 'package:vaps_erp/features/purchasing_management/documents/purchase_waybill/data/purchase_waybill_repository.dart';
import 'package:vaps_erp/features/purchasing_management/documents/purchase_waybill/domain/purchase_waybill_vm.dart';

part 'purchase_waybill_provider.g.dart';

@riverpod
class PurchaseWaybillListNotifier extends _$PurchaseWaybillListNotifier
    with PagedNotifier<PurchaseWaybillListItemVm> {
  @override
  FutureOr<PaginatedData<PurchaseWaybillListItemVm>> build(
    String query,
  ) async {
    return loadData((query: query, page: 0));
  }

  @override
  FutureOr<PaginatedData<PurchaseWaybillListItemVm>> loadData(
    QueryPageArgs args,
  ) async {
    final repo = ref.watch(purchaseWaybillRepoProvider);
    final CancelToken cancelToken = ref.cancelToken();
    return repo.getList(args, cancelToken: cancelToken);
  }
}

@riverpod
class PurchaseWaybillByIdNotifier extends _$PurchaseWaybillByIdNotifier {
  @override
  FutureOr<PurchaseWaybillHeaderDetailsVm?> build() => null;

  Future<void> getById(String id) async {
    state = const AsyncValue.loading();
    final repo = ref.watch(purchaseWaybillRepoProvider);
    state = await AsyncValue.guard(() async {
      return repo.getById(id);
    });
  }
}

@riverpod
class PurchaseWaybillMutationNotifier
    extends _$PurchaseWaybillMutationNotifier {
  @override
  FutureOr<void> build() {}

  Future<void> create(DocumentHeaderRequest request) async {
    state = const AsyncValue.loading();
    final repo = ref.watch(purchaseWaybillRepoProvider);
    state = await AsyncValue.guard(() async {
      await repo.create(request);
      ref.invalidate(purchaseWaybillListProvider);
    });
  }

  Future<void> delete(String id) async {
    state = const AsyncValue.loading();
    final repo = ref.watch(purchaseWaybillRepoProvider);

    state = await AsyncValue.guard(
      () async {
        await repo.delete(id);
        ref.invalidate(purchaseWaybillListProvider);
      },
    );
  }
}
