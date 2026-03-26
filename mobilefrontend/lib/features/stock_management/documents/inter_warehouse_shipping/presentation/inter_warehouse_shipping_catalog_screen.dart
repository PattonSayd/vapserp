import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/app/router/app_router.gr.dart';
import 'package:vaps_erp/features/documents/models/form_state_base.dart';
import 'package:vaps_erp/features/product_catalog/product_catalog_views.dart';
import 'package:vaps_erp/features/products/domain/entities/product.dart';
import 'package:vaps_erp/features/stock_management/documents/inter_warehouse_shipping/presentation/provider/inter_warehouse_shipping_form_controller.dart';
import 'package:vaps_erp/features/stock_management/documents/inter_warehouse_shipping/presentation/provider/inter_warehouse_shipping_header_controller.dart';

@RoutePage()
class InterWarehouseShippingCatalogScreen extends ConsumerStatefulWidget {
  const InterWarehouseShippingCatalogScreen({super.key});

  @override
  ConsumerState<InterWarehouseShippingCatalogScreen> createState() =>
      _InterWarehouseShippingCatalogScreenState();
}

class _InterWarehouseShippingCatalogScreenState
    extends ConsumerState<InterWarehouseShippingCatalogScreen> {
  @override
  Widget build(BuildContext context) {
    final header = ref.read(interWarehouseShippingHeaderControllerProvider);

    Future<InterWarehouseShippingFormState?> onFormPushed(
      bool warnAccepted,
      ProductFormStateBase state,
    ) async {
      return await context.pushRoute<InterWarehouseShippingFormState>(
        InterWarehouseShippingFormRoute(
          state: state as InterWarehouseShippingFormState,
          qtyReadOnly: state.product.hasTracking,
        ),
      );
    }

    ProductFormStateBase initialForm(Product product) {
      return InterWarehouseShippingFormState(
        selectedUnit: product.mainUnit,
        addedQty: header.sumQtyFromBasket(product.id),
        selectedPrice: product.mainUnit.unitPrice,
        product: product,
        warehouse: header.warehouse!,
        toWarehouse: header.toWarehouse!,
        shippingWarehouse: header.shippingWarehouse!,
        project: header.project,
        respCenter: header.respCenter,
      );
    }

    return ProductCalatogViews(
      queryParams: (customer: null, warehouse: header.warehouse),
      onFormPushed: onFormPushed,
      initialForm: initialForm,
    );
  }
}
