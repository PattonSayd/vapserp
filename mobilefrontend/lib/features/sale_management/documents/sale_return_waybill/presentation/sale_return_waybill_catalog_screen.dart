import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/app/router/app_router.gr.dart';
import 'package:vaps_erp/features/documents/models/form_state_base.dart';
import 'package:vaps_erp/features/product_catalog/product_catalog_views.dart';
import 'package:vaps_erp/features/products/domain/entities/product.dart';
import 'package:vaps_erp/features/sale_management/documents/sale_return_waybill/presentation/provider/sale_return_waybill_form_controller.dart';
import 'package:vaps_erp/features/sale_management/documents/sale_return_waybill/presentation/provider/sale_return_waybill_header_controller.dart';
import 'package:vaps_erp/features/warehouses/domain/warehouse.dart';

@RoutePage()
class SaleReturnWaybillCatalogScreen extends ConsumerWidget {
  const SaleReturnWaybillCatalogScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final header = ref.read(saleReturnWaybillHeaderControllerProvider);

    Future<SaleReturnWaybillFormState?> onFormPushed(
      bool warnAccepted,
      ProductFormStateBase state,
    ) async {
      return await context.pushRoute<SaleReturnWaybillFormState>(
        SaleReturnWaybillFormRoute(
          state: state as SaleReturnWaybillFormState,
          warnAccepted: warnAccepted,
          qtyReadOnly: state.product.hasTracking,
        ),
      );
    }

    ProductFormStateBase initialForm(Product product) {
      return SaleReturnWaybillFormState(
        selectedUnit: product.mainUnit,
        addedQty: header.sumQtyFromBasket(product.id),
        selectedPrice: product.mainUnit.unitPrice,
        product: product,
        warehouse: header.warehouse!,
        project: header.project,
        respCenter: header.respCenter,
      );
    }

    return ProductCalatogViews(
      queryParams: (customer: header.customer, warehouse: header.warehouse),
      onFormPushed: onFormPushed,
      initialForm: initialForm,
      policy: WarehousePolicy.skip,
    );
  }
}
