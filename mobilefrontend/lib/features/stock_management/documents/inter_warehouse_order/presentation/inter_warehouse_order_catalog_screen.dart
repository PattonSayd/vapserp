import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/app/router/app_router.gr.dart';
import 'package:vaps_erp/features/documents/models/form_state_base.dart';
import 'package:vaps_erp/features/product_catalog/product_catalog_views.dart';
import 'package:vaps_erp/features/products/domain/entities/product.dart';
import 'package:vaps_erp/features/stock_management/documents/inter_warehouse_order/presentation/provider/inter_warehouse_order_form_controller.dart';
import 'package:vaps_erp/features/stock_management/documents/inter_warehouse_order/presentation/provider/inter_warehouse_order_header_controller.dart';
import 'package:vaps_erp/features/warehouses/domain/warehouse.dart';

@RoutePage()
class InterWarehouseOrderCatalogScreen extends ConsumerWidget {
  const InterWarehouseOrderCatalogScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final header = ref.read(interWarehouseOrderHeaderControllerProvider);

    Future<InterWarehouseOrderFormState?> onFormPushed(
      bool warnAccepted,
      ProductFormStateBase state,
    ) async {
      return await context.pushRoute<InterWarehouseOrderFormState>(
        InterWarehouseOrderFormRoute(
          state: state as InterWarehouseOrderFormState,
          qtyReadOnly: state.product.hasTracking,
        ),
      );
    }

    ProductFormStateBase initialForm(Product product) {
      return InterWarehouseOrderFormState(
        selectedUnit: product.mainUnit,
        addedQty: header.sumQtyFromBasket(product.id),
        selectedPrice: product.mainUnit.unitPrice,
        product: product,
        warehouse: header.warehouse!,
        toWarehouse: header.toWarehouse!,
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
