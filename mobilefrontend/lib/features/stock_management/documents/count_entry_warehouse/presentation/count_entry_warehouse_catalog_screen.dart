import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/app/router/app_router.gr.dart';
import 'package:vaps_erp/features/documents/models/form_state_base.dart';
import 'package:vaps_erp/features/product_catalog/product_catalog_views.dart';
import 'package:vaps_erp/features/products/domain/entities/product.dart';
import 'package:vaps_erp/features/stock_management/documents/count_entry_warehouse/presentation/provider/count_entry_warehouse_form_controller.dart';
import 'package:vaps_erp/features/stock_management/documents/count_entry_warehouse/presentation/provider/count_entry_warehouse_header_controller.dart';
import 'package:vaps_erp/features/warehouses/domain/warehouse.dart';

@RoutePage()
class CountEntryWarehouseCatalogScreen extends ConsumerWidget {
  const CountEntryWarehouseCatalogScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final header = ref.read(countEntryWarehouseHeaderControllerProvider);

    Future<CountEntryWarehouseFormState?> onFormPushed(
      bool warnAccepted,
      ProductFormStateBase state,
    ) async {
      return await context.pushRoute<CountEntryWarehouseFormState>(
        CountEntryWarehouseFormRoute(
          state: state as CountEntryWarehouseFormState,
          qtyReadOnly: state.product.hasTracking,
        ),
      );
    }

    ProductFormStateBase initialForm(Product product) {
      return CountEntryWarehouseFormState(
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
      policy: WarehousePolicy.skip,
    );
  }
}
