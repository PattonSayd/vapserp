import 'dart:async';

import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaps_erp/core/extensions/auto_dispose_ref_extension.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/documents/models/document_request.dart';
import 'package:vaps_erp/features/documents/responsibility_center/responsibility_center_provider.dart';
import 'package:vaps_erp/features/definition_cards/presentation/groups_common_provider.dart';
import 'package:vaps_erp/features/purchasing_management/documents/purchase_request/data/purchase_request_repository.dart';
import 'package:vaps_erp/features/purchasing_management/documents/purchase_request/domain/purchase_request_vm.dart';

part 'purchase_request_provider.g.dart';

@riverpod
class PurchaseRequestListNotifier extends _$PurchaseRequestListNotifier
    with PagedNotifier<PurchaseRequestListItemVm> {
  @override
  FutureOr<PaginatedData<PurchaseRequestListItemVm>> build(
    String query,
  ) async {
    return loadData((query: query, page: 0));
  }

  @override
  FutureOr<PaginatedData<PurchaseRequestListItemVm>> loadData(
    QueryPageArgs args,
  ) async {
    final repo = ref.watch(purchaseRequestRepoProvider);
    final CancelToken cancelToken = ref.cancelToken();
    return repo.getList(args, cancelToken: cancelToken);
  }
}

@riverpod
class PurchaseRequestByIdNotifier extends _$PurchaseRequestByIdNotifier {
  @override
  FutureOr<PurchaseRequestHeaderDetailsVm?> build() => null;

  Future<void> getById(String id) async {
    state = const AsyncValue.loading();
    final repo = ref.watch(purchaseRequestRepoProvider);
    state = await AsyncValue.guard(() async {
      return repo.getById(id);
    });
  }
}

@riverpod
class PurchaseRequestMutationNotifier
    extends _$PurchaseRequestMutationNotifier {
  @override
  FutureOr<void> build() {}

  Future<void> create(DocumentHeaderRequest request) async {
    state = const AsyncValue.loading();
    final repo = ref.watch(purchaseRequestRepoProvider);
    state = await AsyncValue.guard(() async {
      await repo.create(request);
      ref.invalidate(purchaseRequestListProvider);
    });
  }

  Future<void> delete(String id) async {
    state = const AsyncValue.loading();
    final repo = ref.watch(purchaseRequestRepoProvider);

    state = await AsyncValue.guard(
      () async {
        await repo.delete(id);
        ref.invalidate(purchaseRequestListProvider);
      },
    );
  }
}
