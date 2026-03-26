import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/app/router/app_router.gr.dart';
import 'package:vaps_erp/features/documents/models/form_state_base.dart';
import 'package:vaps_erp/features/product_catalog/product_catalog_views.dart';
import 'package:vaps_erp/features/products/domain/entities/product.dart';
import 'package:vaps_erp/features/stock_management/documents/consumable_exti_warehouse/presentation/provider/consumable_exit_warehouse_form_controller.dart';
import 'package:vaps_erp/features/stock_management/documents/consumable_exti_warehouse/presentation/provider/consumable_exit_warehouse_header_controller.dart';

@RoutePage()
class ConsumableExitWarehouseCatalogScreen extends ConsumerWidget {
  const ConsumableExitWarehouseCatalogScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final header = ref.read(consumableExitWarehouseHeaderControllerProvider);

    Future<ConsumableExitWarehouseFormState?> onFormPushed(
      bool warnAccepted,
      ProductFormStateBase state,
    ) async {
      return await context.pushRoute<ConsumableExitWarehouseFormState>(
        ConsumableExitWarehouseFormRoute(
          state: state as ConsumableExitWarehouseFormState,
          qtyReadOnly: state.product.hasTracking,
        ),
      );
    }

    ProductFormStateBase initialForm(Product product) {
      return ConsumableExitWarehouseFormState(
        selectedUnit: product.mainUnit,
        addedQty: header.sumQtyFromBasket(product.id),
        selectedPrice: product.mainUnit.unitPrice,
        product: product,
        warehouse: header.warehouse!,
        project: header.project,
        respCenter: header.respCenter,
        expenses: header.expenses!,
      );
    }

    return ProductCalatogViews(
      queryParams: (customer: null, warehouse: header.warehouse),
      onFormPushed: onFormPushed,
      initialForm: initialForm,
    );
  }
}
