import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/documents/customer/data/customer_service.dart';
import 'package:vaps_erp/features/documents/customer/domain/customer.dart';
import 'package:vaps_erp/features/definition_cards/presentation/groups_common_provider.dart';
import 'package:vaps_erp/features/products/data/dto/filters_request.dart';

final customerRepositoryProvider = Provider.autoDispose<CustomerRepository>(
  (ref) => CustomerRepository(ref.watch(customerServiceProvider)),
  name: 'customerRepositoryProvider',
);

class CustomerRepository {
  final CustomerService _service;
  const CustomerRepository(this._service);

  Future<PaginatedData<Customer>> getCustomers(
    QueryPageArgs args, {
    CancelToken? cancelToken,
  }) async {
    final request = FiltersRequest.search(
      page: args.page,
      filters: [
        ?F.col('name').like(args.query),
      ],
    );

    final response = await _service.getCustomers(
      request,
      cancelToken: cancelToken,
    );

    return response.toEntity;
  }
}
