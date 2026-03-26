import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/documents/expenses/data/expenses_service.dart';
import 'package:vaps_erp/features/documents/expenses/domain/expenses_vm.dart';
import 'package:vaps_erp/features/definition_cards/presentation/groups_common_provider.dart';
import 'package:vaps_erp/features/products/data/dto/filters_request.dart';

final expensesRepositoryProvider = Provider.autoDispose<ExpensesRepository>(
  (ref) => ExpensesRepository(ref.watch(expensesServiceProvider)),
  name: 'expensesRepositoryProvider',
);

class ExpensesRepository {
  final ExpensesService _service;
  const ExpensesRepository(this._service);

  Future<PaginatedData<ExpensesVm>> getExpenses(
    QueryPageArgs args, {
    CancelToken? cancelToken,
  }) async {
    final request = FiltersRequest.search(
      page: args.page,
      filters: [
        ?F.col('name').like(args.query),
        ?F.col('code').like(args.query),
      ],
    );

    final response = await _service.getExpenses(
      request,
      cancelToken: cancelToken,
    );

    return response.toEntity;
  }
}
