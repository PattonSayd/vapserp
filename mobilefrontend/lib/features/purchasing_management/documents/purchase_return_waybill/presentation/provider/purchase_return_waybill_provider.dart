import 'dart:async';

import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaps_erp/core/extensions/auto_dispose_ref_extension.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/documents/models/document_request.dart';
import 'package:vaps_erp/features/documents/responsibility_center/responsibility_center_provider.dart';
import 'package:vaps_erp/features/purchasing_management/documents/purchase_return_waybill/data/purchase_return_waybill_repository.dart';
import 'package:vaps_erp/features/definition_cards/presentation/groups_common_provider.dart';
import 'package:vaps_erp/features/sale_management/documents/sale_waybill/domain/sale_waybill_vm.dart';

part 'purchase_return_waybill_provider.g.dart';

@riverpod
class PurchaseReturnWaybillListNotifier
    extends _$PurchaseReturnWaybillListNotifier
    with PagedNotifier<SaleWaybillVm> {
  @override
  FutureOr<PaginatedData<SaleWaybillVm>> build(String query) async {
    return loadData((query: query, page: 0));
  }

  @override
  FutureOr<PaginatedData<SaleWaybillVm>> loadData(QueryPageArgs args) async {
    final repo = ref.watch(purchaseReturnWaybillRepoProvider);
    final CancelToken cancelToken = ref.cancelToken();
    return repo.getList(args, cancelToken: cancelToken);
  }
}

@riverpod
class PurchaseReturnWaybillByIdNotifier
    extends _$PurchaseReturnWaybillByIdNotifier {
  @override
  FutureOr<SaleWaybillHeaderDetailsVm?> build() => null;

  Future<void> getById(String id) async {
    state = const AsyncValue.loading();
    final repo = ref.watch(purchaseReturnWaybillRepoProvider);
    state = await AsyncValue.guard(() async {
      return repo.getById(id);
    });
  }
}

@riverpod
class PurchaseReturnWaybillMutationNotifier
    extends _$PurchaseReturnWaybillMutationNotifier {
  @override
  FutureOr<void> build() {}

  Future<void> create(DocumentHeaderRequest request) async {
    state = const AsyncValue.loading();
    final repo = ref.watch(purchaseReturnWaybillRepoProvider);
    state = await AsyncValue.guard(() async {
      await repo.create(request);
      ref.invalidate(purchaseReturnWaybillListProvider);
    });
  }

  Future<void> delete(String id) async {
    state = const AsyncValue.loading();
    final repo = ref.watch(purchaseReturnWaybillRepoProvider);

    state = await AsyncValue.guard(
      () async {
        await repo.delete(id);
        ref.invalidate(purchaseReturnWaybillListProvider);
      },
    );
  }
}
