import 'dart:async';

import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaps_erp/core/extensions/auto_dispose_ref_extension.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/documents/models/document_request.dart';
import 'package:vaps_erp/features/documents/responsibility_center/responsibility_center_provider.dart';
import 'package:vaps_erp/features/definition_cards/presentation/groups_common_provider.dart';
import 'package:vaps_erp/features/purchasing_management/documents/purchase_waybill/domain/purchase_waybill_vm.dart';
import 'package:vaps_erp/features/sale_management/documents/sale_return_waybill/data/sale_return_waybill_repository.dart';

part 'sale_return_waybill_provider.g.dart';

@riverpod
class SaleReturnWaybillListNotifier extends _$SaleReturnWaybillListNotifier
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
    final repo = ref.watch(saleReturnWaybillRepoProvider);
    final CancelToken cancelToken = ref.cancelToken();
    return repo.getList(args, cancelToken: cancelToken);
  }
}

@riverpod
class SaleReturnWaybillByIdNotifier extends _$SaleReturnWaybillByIdNotifier {
  @override
  FutureOr<PurchaseWaybillHeaderDetailsVm?> build() => null;

  Future<void> getById(String id) async {
    state = const AsyncValue.loading();
    final repo = ref.watch(saleReturnWaybillRepoProvider);
    state = await AsyncValue.guard(() async {
      return repo.getById(id);
    });
  }
}

@riverpod
class SaleReturnWaybillMutationNotifier
    extends _$SaleReturnWaybillMutationNotifier {
  @override
  FutureOr<void> build() {}

  Future<void> create(DocumentHeaderRequest request) async {
    state = const AsyncValue.loading();
    final repo = ref.watch(saleReturnWaybillRepoProvider);
    state = await AsyncValue.guard(() async {
      await repo.create(request);
      ref.invalidate(saleReturnWaybillListProvider);
    });
  }

  Future<void> delete(String id) async {
    state = const AsyncValue.loading();
    final repo = ref.watch(saleReturnWaybillRepoProvider);

    state = await AsyncValue.guard(
      () async {
        await repo.delete(id);
        ref.invalidate(saleReturnWaybillListProvider);
      },
    );
  }
}
