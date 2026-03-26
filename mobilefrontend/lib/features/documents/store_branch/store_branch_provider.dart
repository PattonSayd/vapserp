import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaps_erp/core/extensions/auto_dispose_ref_extension.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/documents/responsibility_center/responsibility_center_provider.dart';
import 'package:vaps_erp/features/documents/store_branch/data/store_branch_repository.dart';
import 'package:vaps_erp/features/documents/store_branch/domain/store_branch.dart';
import 'package:vaps_erp/features/definition_cards/presentation/groups_common_provider.dart';
part 'store_branch_provider.g.dart';

@riverpod
class StoreBranchNotifier extends _$StoreBranchNotifier
    with PagedNotifier<StoreBranch> {
  @override
  FutureOr<PaginatedData<StoreBranch>> build(
    String query,
    String? byCustomerId,
  ) async {
    return loadData((query: query, page: 0));
  }

  @override
  FutureOr<PaginatedData<StoreBranch>> loadData(QueryPageArgs args) async {
    final repo = ref.watch(storeBranchRepositoryProvider);
    final CancelToken cancelToken = ref.cancelToken();
    return repo.getStoreBranches(
      args,
      id: byCustomerId,
      cancelToken: cancelToken,
    );
  }
}
