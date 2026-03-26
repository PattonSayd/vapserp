import 'dart:async';

import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaps_erp/core/extensions/auto_dispose_ref_extension.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/documents/models/document_request.dart';
import 'package:vaps_erp/features/documents/responsibility_center/responsibility_center_provider.dart';
import 'package:vaps_erp/features/definition_cards/presentation/groups_common_provider.dart';
import 'package:vaps_erp/features/stock_management/documents/product_transfer_slip/data/product_transfer_slip_repository.dart';
import 'package:vaps_erp/features/stock_management/documents/product_transfer_slip/domain/product_transfer_slip_vm.dart';

part 'product_transfer_slip_provider.g.dart';

@riverpod
class ProductTransferSlipListNotifier extends _$ProductTransferSlipListNotifier
    with PagedNotifier<ProductTransferSlipListItemVm> {
  @override
  FutureOr<PaginatedData<ProductTransferSlipListItemVm>> build(
    String query,
  ) async {
    return loadData((query: query, page: 0));
  }

  @override
  FutureOr<PaginatedData<ProductTransferSlipListItemVm>> loadData(
    QueryPageArgs args,
  ) async {
    final repo = ref.watch(productTransferSlipRepoProvider);
    final CancelToken cancelToken = ref.cancelToken();
    return repo.getList(args, cancelToken: cancelToken);
  }
}

@riverpod
class ProductTransferSlipByIdNotifier
    extends _$ProductTransferSlipByIdNotifier {
  @override
  FutureOr<ProductTransferSlipHeaderDetailsVm?> build() => null;

  Future<void> getById(String id) async {
    state = const AsyncValue.loading();
    final repo = ref.watch(productTransferSlipRepoProvider);
    state = await AsyncValue.guard(() async {
      return repo.getById(id);
    });
  }
}

@riverpod
class ProductTransferSlipMutationNotifier
    extends _$ProductTransferSlipMutationNotifier {
  @override
  FutureOr<void> build() {}

  Future<void> create(DocumentHeaderRequest request) async {
    state = const AsyncValue.loading();
    final repo = ref.watch(productTransferSlipRepoProvider);
    state = await AsyncValue.guard(() async {
      await repo.create(request);
      ref.invalidate(productTransferSlipListProvider);
    });
  }

  Future<void> delete(String id) async {
    state = const AsyncValue.loading();
    final repo = ref.watch(productTransferSlipRepoProvider);

    state = await AsyncValue.guard(
      () async {
        await repo.delete(id);
        ref.invalidate(productTransferSlipListProvider);
      },
    );
  }
}
