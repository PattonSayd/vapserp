import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaps_erp/core/extensions/auto_dispose_ref_extension.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/documents/expenses/data/expenses_repository.dart';
import 'package:vaps_erp/features/documents/expenses/domain/expenses_vm.dart';
import 'package:vaps_erp/features/definition_cards/presentation/groups_common_provider.dart';
import 'package:vaps_erp/features/documents/responsibility_center/responsibility_center_provider.dart';
part 'expenses_provider.g.dart';

@riverpod
class ExpensesNotifier extends _$ExpensesNotifier
    with PagedNotifier<ExpensesVm> {
  @override
  FutureOr<PaginatedData<ExpensesVm>> build(String query) async {
    return loadData((query: query, page: 0));
  }

  @override
  FutureOr<PaginatedData<ExpensesVm>> loadData(QueryPageArgs args) async {
    final repo = ref.watch(expensesRepositoryProvider);
    final CancelToken cancelToken = ref.cancelToken();
    return repo.getExpenses(args, cancelToken: cancelToken);
  }
}
