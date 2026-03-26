import 'dart:async';

import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaps_erp/core/extensions/auto_dispose_ref_extension.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/documents/models/document_request.dart';
import 'package:vaps_erp/features/documents/responsibility_center/responsibility_center_provider.dart';
import 'package:vaps_erp/features/definition_cards/presentation/groups_common_provider.dart';
import 'package:vaps_erp/features/stock_management/documents/counting_results_slip/data/counting_results_slip_repository.dart';
import 'package:vaps_erp/features/stock_management/documents/counting_results_slip/domain/counting_results_slip_vm.dart';

part 'counting_results_slip_provider.g.dart';

@riverpod
class CountingResultsSlipListNotifier extends _$CountingResultsSlipListNotifier
    with PagedNotifier<CountingResultsSlipHeaderDetailsVm> {
  @override
  FutureOr<PaginatedData<CountingResultsSlipHeaderDetailsVm>> build(
    String query,
  ) async {
    return loadData((query: query, page: 0));
  }

  @override
  FutureOr<PaginatedData<CountingResultsSlipHeaderDetailsVm>> loadData(
    QueryPageArgs args,
  ) async {
    final repo = ref.watch(countingResultsSlipRepoProvider);
    final CancelToken cancelToken = ref.cancelToken();
    return repo.getList(args, cancelToken: cancelToken);
  }
}

@riverpod
class CountingResultsSlipByIdNotifier
    extends _$CountingResultsSlipByIdNotifier {
  @override
  FutureOr<CountingResultsSlipHeaderDetailsVm?> build() => null;

  Future<void> getById(String id) async {
    state = const AsyncValue.loading();
    final repo = ref.watch(countingResultsSlipRepoProvider);
    state = await AsyncValue.guard(() async {
      return repo.getById(id);
    });
  }
}

@riverpod
class CountingResultsSlipMutationNotifier
    extends _$CountingResultsSlipMutationNotifier {
  @override
  FutureOr<void> build() {}

  Future<void> create(DocumentHeaderRequest request) async {
    state = const AsyncValue.loading();
    final repo = ref.watch(countingResultsSlipRepoProvider);
    state = await AsyncValue.guard(() async {
      await repo.create(request);
      ref.invalidate(countingResultsSlipListProvider);
    });
  }

  Future<void> delete(String id) async {
    state = const AsyncValue.loading();
    final repo = ref.watch(countingResultsSlipRepoProvider);

    state = await AsyncValue.guard(
      () async {
        await repo.delete(id);
        ref.invalidate(countingResultsSlipListProvider);
      },
    );
  }
}
