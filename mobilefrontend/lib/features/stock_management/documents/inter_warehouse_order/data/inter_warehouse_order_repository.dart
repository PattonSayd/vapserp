import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/core/services/api/helper_models/id_request.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/documents/models/document_request.dart';
import 'package:vaps_erp/features/definition_cards/presentation/groups_common_provider.dart';
import 'package:vaps_erp/features/products/data/dto/filters_request.dart';
import 'package:vaps_erp/features/stock_management/documents/inter_warehouse_order/data/inter_warehouse_order_service.dart';
import 'package:vaps_erp/features/stock_management/documents/inter_warehouse_order/domain/inter_warehouse_order_vm.dart';

final interWarehouseOrderRepoProvider =
    Provider.autoDispose<InterWarehouseOrderRepository>(
      (ref) => InterWarehouseOrderRepository(
        ref.watch(interWarehouseOrderServiceProvider),
      ),
      name: 'interWarehouseOrderRepoProvider',
    );

class InterWarehouseOrderRepository {
  final InterWarehouseOrderService _service;
  const InterWarehouseOrderRepository(this._service);

  Future<PaginatedData<InterWarehouseOrderListItemVm>> getList(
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

    final response = await _service.getList(
      request,
      cancelToken: cancelToken,
    );

    return response.toEntity;
  }

  Future<InterWarehouseOrderHeaderDetailsVm> getById(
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
