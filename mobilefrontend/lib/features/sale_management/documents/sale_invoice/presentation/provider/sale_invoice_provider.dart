import 'dart:async';
import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaps_erp/core/extensions/auto_dispose_ref_extension.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/documents/models/document_request.dart';
import 'package:vaps_erp/features/documents/responsibility_center/responsibility_center_provider.dart';
import 'package:vaps_erp/features/definition_cards/presentation/groups_common_provider.dart';
import 'package:vaps_erp/features/sale_management/documents/sale_invoice/data/sale_invoice_repository.dart';
import 'package:vaps_erp/features/sale_management/documents/sale_invoice/domain/sele_invoice_vm.dart';

part 'sale_invoice_provider.g.dart';

@riverpod
class SaleInvoiceListNotifier extends _$SaleInvoiceListNotifier
    with PagedNotifier<SaleInvoiceListItemVm> {
  @override
  FutureOr<PaginatedData<SaleInvoiceListItemVm>> build(
    String query,
  ) async {
    return loadData((query: query, page: 0));
  }

  @override
  FutureOr<PaginatedData<SaleInvoiceListItemVm>> loadData(
    QueryPageArgs args,
  ) async {
    final repo = ref.watch(saleInvoiceRepoProvider);
    final CancelToken cancelToken = ref.cancelToken();
    return repo.getList(args, cancelToken: cancelToken);
  }
}

@riverpod
class SaleInvoiceByIdNotifier extends _$SaleInvoiceByIdNotifier {
  @override
  FutureOr<SaleInvoiceHeaderDetailsVm?> build() => null;

  Future<void> getById(String id) async {
    state = const AsyncValue.loading();
    final repo = ref.watch(saleInvoiceRepoProvider);
    state = await AsyncValue.guard(() async {
      return repo.getById(id);
    });
  }
}

@riverpod
class SaleInvoiceMutationNotifier extends _$SaleInvoiceMutationNotifier {
  @override
  FutureOr<void> build() {}

  Future<void> create(DocumentHeaderRequest request) async {
    state = const AsyncValue.loading();
    final repo = ref.watch(saleInvoiceRepoProvider);
    state = await AsyncValue.guard(() async {
      await repo.create(request);
      ref.invalidate(saleInvoiceListProvider);
    });
  }

  Future<void> delete(String id) async {
    state = const AsyncValue.loading();
    final repo = ref.watch(saleInvoiceRepoProvider);

    state = await AsyncValue.guard(
      () async {
        await repo.delete(id);
        ref.invalidate(saleInvoiceListProvider);
      },
    );
  }
}
