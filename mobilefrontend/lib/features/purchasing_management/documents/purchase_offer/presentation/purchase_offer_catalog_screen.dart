import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/app/router/app_router.gr.dart';
import 'package:vaps_erp/features/documents/models/form_state_base.dart';
import 'package:vaps_erp/features/product_catalog/product_catalog_views.dart';
import 'package:vaps_erp/features/products/domain/entities/product.dart';
import 'package:vaps_erp/features/purchasing_management/documents/purchase_offer/presentation/provider/purchase_offer_form_controller.dart';
import 'package:vaps_erp/features/purchasing_management/documents/purchase_offer/presentation/provider/purchase_offer_header_controller.dart';
import 'package:vaps_erp/features/warehouses/domain/warehouse.dart';

@RoutePage()
class PurchaseOfferCatalogScreen extends ConsumerWidget {
  const PurchaseOfferCatalogScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final header = ref.read(purchaseOfferHeaderControllerProvider);

    Future<PurchaseOfferFormState?> onFormPushed(
      bool warnAccepted,
      ProductFormStateBase state,
    ) async {
      return await context.pushRoute<PurchaseOfferFormState>(
        PurchaseOfferFormRoute(
          state: state as PurchaseOfferFormState,
          warnAccepted: warnAccepted,
          qtyReadOnly: state.product.hasTracking,
        ),
      );
    }

    ProductFormStateBase initialForm(
      Product product,
    ) {
      return PurchaseOfferFormState(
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
