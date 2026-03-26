import 'dart:async';

import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaps_erp/core/extensions/auto_dispose_ref_extension.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/documents/models/document_request.dart';
import 'package:vaps_erp/features/documents/responsibility_center/responsibility_center_provider.dart';
import 'package:vaps_erp/features/definition_cards/presentation/groups_common_provider.dart';
import 'package:vaps_erp/features/purchasing_management/documents/purchase_offer/data/purchase_offer_repository.dart';
import 'package:vaps_erp/features/purchasing_management/documents/purchase_offer/domain/purchase_offer_vm.dart';

part 'purchase_offer_provider.g.dart';

@riverpod
class PurchaseOfferListNotifier extends _$PurchaseOfferListNotifier
    with PagedNotifier<PurchaseOfferListItemVm> {
  @override
  FutureOr<PaginatedData<PurchaseOfferListItemVm>> build(
    String query,
  ) async {
    return loadData((query: query, page: 0));
  }

  @override
  FutureOr<PaginatedData<PurchaseOfferListItemVm>> loadData(
    QueryPageArgs args,
  ) async {
    final repo = ref.watch(purchaseOfferRepoProvider);
    final CancelToken cancelToken = ref.cancelToken();
    return repo.getList(args, cancelToken: cancelToken);
  }
}

@riverpod
class PurchaseOfferByIdNotifier extends _$PurchaseOfferByIdNotifier {
  @override
  FutureOr<PurchaseOfferHeaderDetailsVm?> build() => null;

  Future<void> getById(String id) async {
    state = const AsyncValue.loading();
    final repo = ref.watch(purchaseOfferRepoProvider);
    state = await AsyncValue.guard(() async {
      return repo.getById(id);
    });
  }
}

@riverpod
class PurchaseOfferMutationNotifier extends _$PurchaseOfferMutationNotifier {
  @override
  FutureOr<void> build() {}

  Future<void> create(DocumentHeaderRequest request) async {
    state = const AsyncValue.loading();
    final repo = ref.watch(purchaseOfferRepoProvider);
    state = await AsyncValue.guard(() async {
      await repo.create(request);
      ref.invalidate(purchaseOfferListProvider);
    });
  }

  Future<void> delete(String id) async {
    state = const AsyncValue.loading();
    final repo = ref.watch(purchaseOfferRepoProvider);

    state = await AsyncValue.guard(
      () async {
        await repo.delete(id);
        ref.invalidate(purchaseOfferListProvider);
      },
    );
  }
}
