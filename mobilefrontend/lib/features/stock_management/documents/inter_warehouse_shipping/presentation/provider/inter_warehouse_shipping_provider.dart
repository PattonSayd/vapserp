import 'dart:async';

import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaps_erp/core/extensions/auto_dispose_ref_extension.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/documents/models/document_request.dart';
import 'package:vaps_erp/features/documents/responsibility_center/responsibility_center_provider.dart';
import 'package:vaps_erp/features/definition_cards/presentation/groups_common_provider.dart';
import 'package:vaps_erp/features/stock_management/documents/inter_warehouse_shipping/data/inter_warehouse_shipping_repository.dart';
import 'package:vaps_erp/features/stock_management/documents/inter_warehouse_shipping/domain/inter_warehouse_shipping_vm.dart';

part 'inter_warehouse_shipping_provider.g.dart';

@riverpod
class InterWarehouseShippingListNotifier
    extends _$InterWarehouseShippingListNotifier
    with PagedNotifier<InterWarehouseShippingListItemVm> {
  @override
  FutureOr<PaginatedData<InterWarehouseShippingListItemVm>> build(
    String query,
  ) async {
    return loadData((query: query, page: 0));
  }

  @override
  FutureOr<PaginatedData<InterWarehouseShippingListItemVm>> loadData(
    QueryPageArgs args,
  ) async {
    final repo = ref.watch(interWarehouseShippingRepoProvider);
    final CancelToken cancelToken = ref.cancelToken();
    return repo.getList(args, cancelToken: cancelToken);
  }
}

@riverpod
class InterWarehouseShippingByIdNotifier
    extends _$InterWarehouseShippingByIdNotifier {
  @override
  FutureOr<InterWarehouseShippingHeaderDetailsVm?> build() => null;

  Future<void> getById(String id) async {
    state = const AsyncValue.loading();
    final repo = ref.watch(interWarehouseShippingRepoProvider);
    state = await AsyncValue.guard(() async {
      return repo.getById(id);
    });
  }
}

@riverpod
class InterWarehouseShippingMutationNotifier
    extends _$InterWarehouseShippingMutationNotifier {
  @override
  FutureOr<void> build() {}

  Future<void> create(DocumentHeaderRequest request) async {
    state = const AsyncValue.loading();
    final repo = ref.watch(interWarehouseShippingRepoProvider);
    state = await AsyncValue.guard(() async {
      await repo.create(request);
      ref.invalidate(interWarehouseShippingListProvider);
    });
  }

  Future<void> delete(String id) async {
    state = const AsyncValue.loading();
    final repo = ref.watch(interWarehouseShippingRepoProvider);

    state = await AsyncValue.guard(
      () async {
        await repo.delete(id);
        ref.invalidate(interWarehouseShippingListProvider);
      },
    );
  }
}
