import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/app/router/app_router.gr.dart';
import 'package:vaps_erp/features/documents/models/form_state_base.dart';
import 'package:vaps_erp/features/product_catalog/product_catalog_views.dart';
import 'package:vaps_erp/features/products/domain/entities/product.dart';
import 'package:vaps_erp/features/purchasing_management/documents/purchase_request/presentation/provider/purchase_request_form_controller.dart';
import 'package:vaps_erp/features/purchasing_management/documents/purchase_request/presentation/provider/purchase_request_header_controller.dart';
import 'package:vaps_erp/features/warehouses/domain/warehouse.dart';

@RoutePage()
class PurchaseRequestCatalogScreen extends ConsumerWidget {
  const PurchaseRequestCatalogScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final header = ref.read(purchaseRequestHeaderControllerProvider);

    Future<PurchaseRequestFormState?> onFormPushed(
      bool warnAccepted,
      ProductFormStateBase state,
    ) async {
      return await context.pushRoute<PurchaseRequestFormState>(
        PurchaseRequestFormRoute(
          state: state as PurchaseRequestFormState,
          warnAccepted: warnAccepted,
          qtyReadOnly: state.product.hasTracking,
        ),
      );
    }

    ProductFormStateBase initialForm(
      Product product,
    ) {
      return PurchaseRequestFormState(
        selectedUnit: product.mainUnit,
        addedQty: header.sumQtyFromBasket(product.id),
        product: product,
        warehouse: header.warehouse!,
        project: header.project,
        respCenter: header.respCenter,
      );
    }

    return ProductCalatogViews(
      queryParams: (customer: null, warehouse: header.warehouse),
      onFormPushed: onFormPushed,
      initialForm: initialForm,
      policy: WarehousePolicy.skip,
    );
  }
}
