import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/definition_cards/presentation/groups_common_provider.dart';
import 'package:vaps_erp/features/documents/address/data/address_dto.dart';
import 'package:vaps_erp/features/documents/address/data/address_service.dart';
import 'package:vaps_erp/features/products/data/dto/filters_request.dart';

final addressRepositoryProvider = Provider.autoDispose<AddressRepository>(
  (ref) => AddressRepository(ref.watch(addressServiceProvider)),
  name: 'addressRepositoryProvider',
);

class AddressRepository {
  final AddressService _service;
  const AddressRepository(this._service);

  Future<PaginatedData<AddressVm>> getAddresses(
    QueryPageArgs args, {
    String? id,
    CancelToken? cancelToken,
  }) async {
    final request = FiltersRequest.search(
      page: args.page,
      filters: [
        ?F.col('name').like(args.query),
        ?F.col('code').like(args.query),
        ?F.col('customer.id').eq(id),
      ],
    );

    final response = await _service.getAddresses(
      request,
      cancelToken: cancelToken,
    );

    return response.toEntity;
  }
}
