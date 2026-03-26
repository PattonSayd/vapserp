import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/core/services/api/helper_models/id_request.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/documents/models/document_request.dart';
import 'package:vaps_erp/features/sale_management/documents/sale_waybill/data/sale_waybill_service.dart';
import 'package:vaps_erp/features/definition_cards/presentation/groups_common_provider.dart';
import 'package:vaps_erp/features/sale_management/documents/sale_waybill/domain/sale_waybill_vm.dart';
import 'package:vaps_erp/features/products/data/dto/filters_request.dart';

final saleWaybillRepoProvider = Provider.autoDispose<SaleWaybillRepository>(
  (ref) => SaleWaybillRepository(
    ref.watch(saleWaybillServiceProvider),
  ),
  name: 'saleWaybillRepoProvider',
);

class SaleWaybillRepository {
  final SaleWaybillService _service;
  const SaleWaybillRepository(this._service);

  Future<PaginatedData<SaleWaybillVm>> getSaleWaybills(
    QueryPageArgs args, {
    CancelToken? cancelToken,
  }) async {
    final request = FiltersRequest.search(
      page: args.page,
      filters: [
        ?F.col('documentNumber').inOp(args.query),
        ?F.col('documentSerial').inOp(args.query),
        ?F.col('externalDocumentNumber').inOp(args.query),
      ],
    );

    final response = await _service.getSaleWaybills(
      request,
      cancelToken: cancelToken,
    );

    return response.toEntity;
  }

  Future<SaleWaybillHeaderDetailsVm> getById(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final response = await _service.getById(
      IdRequest(id: id),
      cancelToken: cancelToken,
    );
    return response.toEntity;
  }

  Future<void> create(
    DocumentHeaderRequest request, {
    CancelToken? cancelToken,
  }) async {
    await _service.create(request, cancelToken: cancelToken);
  }

  Future<void> delete(
    String id, {
    CancelToken? cancelToken,
  }) async {
    await _service.delete(IdRequest(id: id), cancelToken: cancelToken);
  }
}
