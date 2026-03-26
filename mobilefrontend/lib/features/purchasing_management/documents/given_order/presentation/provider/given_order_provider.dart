import 'dart:async';

import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaps_erp/core/extensions/auto_dispose_ref_extension.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/documents/models/document_request.dart';
import 'package:vaps_erp/features/documents/responsibility_center/responsibility_center_provider.dart';
import 'package:vaps_erp/features/definition_cards/presentation/groups_common_provider.dart';
import 'package:vaps_erp/features/purchasing_management/documents/given_order/data/given_order_repository.dart';
import 'package:vaps_erp/features/purchasing_management/documents/given_order/domain/given_order_vm.dart';

part 'given_order_provider.g.dart';

@riverpod
class GivenOrderListNotifier extends _$GivenOrderListNotifier
    with PagedNotifier<GivenOrderListItemVm> {
  @override
  FutureOr<PaginatedData<GivenOrderListItemVm>> build(
    String query,
  ) async {
    return loadData((query: query, page: 0));
  }

  @override
  FutureOr<PaginatedData<GivenOrderListItemVm>> loadData(
    QueryPageArgs args,
  ) async {
    final repo = ref.watch(givenOrderRepoProvider);
    final CancelToken cancelToken = ref.cancelToken();
    return repo.getList(args, cancelToken: cancelToken);
  }
}

@riverpod
class GivenOrderByIdNotifier extends _$GivenOrderByIdNotifier {
  @override
  FutureOr<GivenOrderHeaderDetailsVm?> build() => null;

  Future<void> getById(String id) async {
    state = const AsyncValue.loading();
    final repo = ref.watch(givenOrderRepoProvider);
    state = await AsyncValue.guard(() async {
      return repo.getById(id);
    });
  }
}

@riverpod
class GivenOrderMutationNotifier extends _$GivenOrderMutationNotifier {
  @override
  FutureOr<void> build() {}

  Future<void> create(DocumentHeaderRequest request) async {
    state = const AsyncValue.loading();
    final repo = ref.watch(givenOrderRepoProvider);
    state = await AsyncValue.guard(() async {
      await repo.create(request);
      ref.invalidate(givenOrderListProvider);
    });
  }

  Future<void> delete(String id) async {
    state = const AsyncValue.loading();
    final repo = ref.watch(givenOrderRepoProvider);

    state = await AsyncValue.guard(
      () async {
        await repo.delete(id);
        ref.invalidate(givenOrderListProvider);
      },
    );
  }
}
