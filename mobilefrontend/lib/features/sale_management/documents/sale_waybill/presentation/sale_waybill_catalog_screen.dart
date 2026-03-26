import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/app/router/app_router.gr.dart';
import 'package:vaps_erp/features/documents/models/form_state_base.dart';
import 'package:vaps_erp/features/sale_management/documents/sale_waybill/presentation/provider/sale_waybill_form_controller.dart';
import 'package:vaps_erp/features/sale_management/documents/sale_waybill/presentation/provider/sale_waybill_header_controller.dart';
import 'package:vaps_erp/features/product_catalog/product_catalog_views.dart';
import 'package:vaps_erp/features/products/domain/entities/product.dart';

@RoutePage()
class SaleWaybillCatalogScreen extends ConsumerWidget {
  const SaleWaybillCatalogScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final header = ref.read(saleWaybillHeaderControllerProvider);

    Future<SaleWaybillFormState?> onSaleWaybillFormPushed(
      bool warnAccepted,
      ProductFormStateBase state,
    ) async {
      return await context.pushRoute<SaleWaybillFormState>(
        SaleWaybillFormRoute(
          state: state as SaleWaybillFormState,
          warnAccepted: warnAccepted,
          qtyReadOnly: state.product.hasTracking,
        ),
      );
    }

    ProductFormStateBase initialForm(Product product) {
      return SaleWaybillFormState(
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
      onFormPushed: onSaleWaybillFormPushed,
      initialForm: initialForm,
    );
  }
}
