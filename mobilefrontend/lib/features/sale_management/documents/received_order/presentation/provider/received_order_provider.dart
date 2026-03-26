import 'dart:async';

import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaps_erp/core/extensions/auto_dispose_ref_extension.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/documents/models/document_request.dart';
import 'package:vaps_erp/features/documents/responsibility_center/responsibility_center_provider.dart';
import 'package:vaps_erp/features/definition_cards/presentation/groups_common_provider.dart';
import 'package:vaps_erp/features/sale_management/documents/received_order/data/received_order_repository.dart';
import 'package:vaps_erp/features/sale_management/documents/received_order/domain/received_order_vm.dart';

part 'received_order_provider.g.dart';

@riverpod
class ReceivedOrderListNotifier extends _$ReceivedOrderListNotifier
    with PagedNotifier<ReceivedOrderListItemVm> {
  @override
  FutureOr<PaginatedData<ReceivedOrderListItemVm>> build(
    String query,
  ) async {
    return loadData((query: query, page: 0));
  }

  @override
  FutureOr<PaginatedData<ReceivedOrderListItemVm>> loadData(
    QueryPageArgs args,
  ) async {
    final repo = ref.watch(receivedOrderRepoProvider);
    final CancelToken cancelToken = ref.cancelToken();
    return repo.getList(args, cancelToken: cancelToken);
  }
}

@riverpod
class ReceivedOrderByIdNotifier extends _$ReceivedOrderByIdNotifier {
  @override
  FutureOr<ReceivedOrderHeaderDetailsVm?> build() => null;

  Future<void> getById(String id) async {
    state = const AsyncValue.loading();
    final repo = ref.watch(receivedOrderRepoProvider);
    state = await AsyncValue.guard(() async {
      return repo.getById(id);
    });
  }
}

@riverpod
class ReceivedOrderMutationNotifier extends _$ReceivedOrderMutationNotifier {
  @override
  FutureOr<void> build() {}

  Future<void> create(DocumentHeaderRequest request) async {
    state = const AsyncValue.loading();
    final repo = ref.watch(receivedOrderRepoProvider);
    state = await AsyncValue.guard(() async {
      await repo.create(request);
      ref.invalidate(receivedOrderListProvider);
    });
  }

  Future<void> delete(String id) async {
    state = const AsyncValue.loading();
    final repo = ref.watch(receivedOrderRepoProvider);

    state = await AsyncValue.guard(
      () async {
        await repo.delete(id);
        ref.invalidate(receivedOrderListProvider);
      },
    );
  }
}
