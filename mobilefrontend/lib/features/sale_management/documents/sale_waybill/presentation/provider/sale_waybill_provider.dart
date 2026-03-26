import 'dart:async';

import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaps_erp/core/extensions/auto_dispose_ref_extension.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/documents/models/document_request.dart';
import 'package:vaps_erp/features/documents/responsibility_center/responsibility_center_provider.dart';
import 'package:vaps_erp/features/sale_management/documents/sale_waybill/data/sale_waybill_repository.dart';
import 'package:vaps_erp/features/definition_cards/presentation/groups_common_provider.dart';
import 'package:vaps_erp/features/sale_management/documents/sale_waybill/domain/sale_waybill_vm.dart';
part 'sale_waybill_provider.g.dart';

@riverpod
class SaleWaybillListNotifier extends _$SaleWaybillListNotifier
    with PagedNotifier<SaleWaybillVm> {
  @override
  FutureOr<PaginatedData<SaleWaybillVm>> build(String query) async {
    return loadData((query: query, page: 0));
  }

  @override
  FutureOr<PaginatedData<SaleWaybillVm>> loadData(QueryPageArgs args) async {
    final repo = ref.watch(saleWaybillRepoProvider);
    final CancelToken cancelToken = ref.cancelToken();
    return repo.getSaleWaybills(args, cancelToken: cancelToken);
  }
}

@riverpod
class SaleWaybillByIdNotifier extends _$SaleWaybillByIdNotifier {
  @override
  FutureOr<SaleWaybillHeaderDetailsVm?> build() => null;

  Future<void> getById(String id) async {
    state = const AsyncValue.loading();
    final repo = ref.watch(saleWaybillRepoProvider);
    state = await AsyncValue.guard(() async {
      return repo.getById(id);
    });
  }
}

@riverpod
class SaleWaybillMutationNotifier extends _$SaleWaybillMutationNotifier {
  @override
  FutureOr<void> build() {}

  Future<void> create(DocumentHeaderRequest request) async {
    state = const AsyncValue.loading();
    final repo = ref.watch(saleWaybillRepoProvider);
    state = await AsyncValue.guard(() async {
      await repo.create(request);
      ref.invalidate(saleWaybillListProvider);
    });
  }

  Future<void> delete(String id) async {
    state = const AsyncValue.loading();
    final repo = ref.watch(saleWaybillRepoProvider);

    state = await AsyncValue.guard(
      () async {
        await repo.delete(id);
        ref.invalidate(saleWaybillListProvider);
      },
    );
  }
}
