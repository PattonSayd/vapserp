import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/definition_cards/presentation/groups_common_provider.dart';
import 'package:vaps_erp/features/documents/service_item/data/service_item_service.dart';
import 'package:vaps_erp/features/documents/service_item/domain/service_item_vm.dart';
import 'package:vaps_erp/features/products/data/dto/filters_request.dart';

final serviceItemRepositoryProvider =
    Provider.autoDispose<ServiceItemRepository>(
      (ref) => ServiceItemRepository(ref.watch(serviceItemServiceProvider)),
      name: 'serviceItemRepositoryProvider',
    );

class ServiceItemRepository {
  final ServiceItemService _service;
  const ServiceItemRepository(this._service);

  Future<PaginatedData<ServiceItemVm>> getList(
    QueryPageArgs args, {
    CancelToken? cancelToken,
  }) async {
    final request = FiltersRequest.search(
      page: args.page,
      filters: [
        ?F.col('name').like(args.query),
      ],
    );

    final response = await _service.getList(
      request,
      cancelToken: cancelToken,
    );

    return response.toEntity;
  }
}
