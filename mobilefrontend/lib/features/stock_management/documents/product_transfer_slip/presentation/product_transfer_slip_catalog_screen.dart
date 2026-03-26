import 'package:auto_route/auto_route.dart';
import 'package:collection/collection.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/app/router/app_router.gr.dart';
import 'package:vaps_erp/features/documents/models/form_state_base.dart';
import 'package:vaps_erp/features/product_catalog/product_catalog_views.dart';
import 'package:vaps_erp/features/product_catalog/product_lines_provider.dart';
import 'package:vaps_erp/features/products/domain/entities/product.dart';
import 'package:vaps_erp/features/stock_management/documents/product_transfer_slip/presentation/product_transfer_slip_form_screen.dart';
import 'package:vaps_erp/features/stock_management/documents/product_transfer_slip/presentation/provider/product_transfer_slip_form_controller.dart';
import 'package:vaps_erp/features/stock_management/documents/product_transfer_slip/presentation/provider/product_transfer_slip_header_controller.dart';

@RoutePage()
class ProductTransferSlipCatalogScreen extends ConsumerStatefulWidget {
  const ProductTransferSlipCatalogScreen({super.key});

  @override
  ConsumerState<ProductTransferSlipCatalogScreen> createState() =>
      _ProductTransferSlipCatalogScreenState();
}

class _ProductTransferSlipCatalogScreenState
    extends ConsumerState<ProductTransferSlipCatalogScreen> {
  ProductTransferSlipHeaderState get _header =>
      ref.read(productTransferSlipHeaderControllerProvider);

  Future<ProductTransferSlipFormState?> _onFormPushed(
    ProductFormStateBase state,
  ) async {
    final currentState = state as ProductTransferSlipFormState;

    final raw = ref.read(productLinesControllerProvider);
    final lineForms = raw.values.whereType<ProductTransferSlipFormState>();

    final inboundInBasket = _header.forms.firstWhereOrNull(
      (f) => f.movementType == StockMovementType.inbound,
    );

    final bool sameProductInboundInBasket = _header.forms.any(
      (f) =>
          f.movementType == StockMovementType.inbound &&
          f.product.id == currentState.product.id,
    );

    final bool sameProductOutboundInBasket = _header.forms.any(
      (f) =>
          f.movementType == StockMovementType.outbound &&
          f.product.id == currentState.product.id,
    );

    final bool hasInboundIn = sameProductInboundInBasket;

    final inboundInDraft = lineForms.firstWhereOrNull(
      (f) => f.movementType == StockMovementType.inbound,
    );

    final bool isEditingInboundDraft =
        inboundInDraft != null &&
        inboundInDraft.product.id == currentState.product.id;

    late StockMovementType movementType;
    StockMovementType? disableMovement;

    if (inboundInBasket != null) {
      movementType = StockMovementType.outbound;
      disableMovement = StockMovementType.inbound;
    } else {
      if (inboundInDraft != null) {
        if (isEditingInboundDraft) {
          disableMovement = null;

          if (sameProductOutboundInBasket) {
            disableMovement = StockMovementType.inbound;
          }

          movementType =
              (disableMovement == StockMovementType.inbound &&
                  currentState.movementType == StockMovementType.inbound)
              ? StockMovementType.outbound
              : currentState.movementType;
        } else {
          movementType = StockMovementType.outbound;
          disableMovement = StockMovementType.inbound;
        }
      } else {
        disableMovement = sameProductOutboundInBasket
            ? StockMovementType.inbound
            : null;

        movementType =
            (disableMovement == StockMovementType.inbound &&
                currentState.movementType == StockMovementType.inbound)
            ? StockMovementType.outbound
            : currentState.movementType;
      }
    }

    return context.pushRoute<ProductTransferSlipFormState>(
      ProductTransferSlipFormRoute(
        state: currentState.copyWith(
          movementType: movementType,
        ),
        qtyReadOnly: currentState.product.hasTracking,
        disableMovement: disableMovement,
        hasInboundIn: hasInboundIn,
      ),
    );
  }

  ProductFormStateBase _initialForm(Product product) {
    return ProductTransferSlipFormState(
      selectedUnit: product.mainUnit,
      addedQty: _header.sumQtyFromBasket(product.id),
      selectedPrice: product.mainUnit.unitPrice,
      product: product,
      warehouse: _header.warehouse!,
      project: _header.project,
      respCenter: _header.respCenter,
    );
  }

  @override
  Widget build(BuildContext context) {
    return ProductCalatogViews(
      queryParams: (customer: null, warehouse: _header.warehouse),
      onFormPushed: (__, state) => _onFormPushed(state),
      initialForm: _initialForm,
      viewMode: ProductViewMode.compact,
    );
  }
}
