import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaps_erp/core/extensions/auto_dispose_ref_extension.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/documents/customer/data/customer_repository.dart';
import 'package:vaps_erp/features/documents/customer/domain/customer.dart';
import 'package:vaps_erp/features/documents/responsibility_center/responsibility_center_provider.dart';
import 'package:vaps_erp/features/definition_cards/presentation/groups_common_provider.dart';
part 'customer_provider.g.dart';

@riverpod
class CustomerNotifier extends _$CustomerNotifier with PagedNotifier<Customer> {
  @override
  FutureOr<PaginatedData<Customer>> build(String query) async {
    return loadData((query: query, page: 0));
  }

  @override
  FutureOr<PaginatedData<Customer>> loadData(QueryPageArgs args) async {
    final repo = ref.watch(customerRepositoryProvider);
    final CancelToken cancelToken = ref.cancelToken();
    return repo.getCustomers(args, cancelToken: cancelToken);
  }
}
