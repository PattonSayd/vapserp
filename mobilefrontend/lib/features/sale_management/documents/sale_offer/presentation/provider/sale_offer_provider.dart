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
import 'package:vaps_erp/features/sale_management/documents/sale_offer/data/sale_offer_repository.dart';
import 'package:vaps_erp/features/sale_management/documents/sale_offer/domain/sale_offer_vm.dart';

part 'sale_offer_provider.g.dart';

@riverpod
class SaleOfferListNotifier extends _$SaleOfferListNotifier
    with PagedNotifier<SaleOfferListItemVm> {
  @override
  FutureOr<PaginatedData<SaleOfferListItemVm>> build(
    String query,
  ) async {
    return loadData((query: query, page: 0));
  }

  @override
  FutureOr<PaginatedData<SaleOfferListItemVm>> loadData(
    QueryPageArgs args,
  ) async {
    final repo = ref.watch(saleOfferRepoProvider);
    final CancelToken cancelToken = ref.cancelToken();
    return repo.getList(args, cancelToken: cancelToken);
  }
}

@riverpod
class SaleOfferByIdNotifier extends _$SaleOfferByIdNotifier {
  @override
  FutureOr<SaleOfferHeaderDetailsVm?> build() => null;

  Future<void> getById(String id) async {
    state = const AsyncValue.loading();
    final repo = ref.watch(saleOfferRepoProvider);
    state = await AsyncValue.guard(() async {
      return repo.getById(id);
    });
  }
}

@riverpod
class SaleOfferMutationNotifier extends _$SaleOfferMutationNotifier {
  @override
  FutureOr<void> build() {}

  Future<void> create(DocumentHeaderRequest request) async {
    state = const AsyncValue.loading();
    final repo = ref.watch(saleOfferRepoProvider);
    state = await AsyncValue.guard(() async {
      await repo.create(request);
      ref.invalidate(saleOfferListProvider);
    });
  }

  Future<void> delete(String id) async {
    state = const AsyncValue.loading();
    final repo = ref.watch(saleOfferRepoProvider);

    state = await AsyncValue.guard(
      () async {
        await repo.delete(id);
        ref.invalidate(saleOfferListProvider);
      },
    );
  }
}
