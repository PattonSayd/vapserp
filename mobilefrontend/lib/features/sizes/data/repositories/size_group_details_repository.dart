import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/core/services/api/helper_models/id_request.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/products/data/dto/filters_request.dart';
import 'package:vaps_erp/features/sizes/data/dtos/size_group_details_dto.dart';
import 'package:vaps_erp/features/sizes/data/services/size_group_details_service.dart';
import 'package:vaps_erp/features/sizes/domain/size_group_details.dart';
import 'package:vaps_erp/features/sizes/presentation/size_group_details_provider.dart';

final sizeGroupDetailsRepoProvider =
    Provider.autoDispose<SizeGroupDetailsRepository>(
      (ref) => SizeGroupDetailsRepository(
        ref.watch(sizeGroupDetailsServiceProvider),
      ),
      name: 'sizeGroupDetailsRepoProvider',
    );

class SizeGroupDetailsRepository {
  final SizeGroupDetailsService _service;
  const SizeGroupDetailsRepository(this._service);

  Future<PaginatedData<SizeGroupDetails>> getGroupDetails(
    ({String query, int page}) args, {
    CancelToken? cancelToken,
  }) async {
    final request = FiltersRequest.search(
      page: args.page,
      filters: [
        ?F.col('name').like(args.query),
      ],
    );

    final PaginatedDataDto<SizeGroupDetailsDto> response = await _service
        .getGroupDetails(
          request,
          cancelToken: cancelToken,
        );

    return response.toEntity;
  }

  Future<SizeGroupDetails> get(
    String id, {
    required DetailsQueryType type,
    CancelToken? cancelToken,
  }) async {
    final response = await _service.get(
      IdRequest(id: id),
      type: type,
      cancelToken: cancelToken,
    );

    return response.toEntity;
  }

  // TODO
  // Future<void> create(
  //   XXX request, {
  //   CancelToken? cancelToken,
  // }) async {
  //   await _service.create(request, cancelToken: cancelToken);
  // }

  // Future<void> delete(
  //   String id, {
  //   CancelToken? cancelToken,
  // }) async {
  //   await _service.delete(IdRequest(id: id), cancelToken: cancelToken);
  // }
}
