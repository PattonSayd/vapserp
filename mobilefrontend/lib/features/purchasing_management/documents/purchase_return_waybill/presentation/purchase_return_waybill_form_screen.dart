import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_library/ui_library.dart';
import 'package:vaps_erp/core/theme/extensions/module_icon_colors_extension.dart';
import 'package:vaps_erp/features/documents/batch_number/batch_number_picker_field.dart';

import 'package:vaps_erp/features/documents/components/botton_summery_rows.dart';
import 'package:vaps_erp/features/documents/components/color_and_size_picker_field.dart';
import 'package:vaps_erp/features/documents/components/number_form_field.dart';
import 'package:vaps_erp/features/documents/components/quantity_text_field.dart';
import 'package:vaps_erp/features/documents/components/proiduct_discount_field.dart';
import 'package:vaps_erp/features/documents/components/toggle_details_tile.dart';
import 'package:vaps_erp/features/documents/count_per_warehouse/data/count_per_warehouse_param.dart';
import 'package:vaps_erp/features/documents/customer/domain/customer.dart';
import 'package:vaps_erp/features/documents/projects/project_picker_field.dart';
import 'package:vaps_erp/features/documents/responsibility_center/repsonsibility_center_picker_filed.dart';
import 'package:vaps_erp/features/purchasing_management/documents/purchase_return_waybill/presentation/provider/purchase_return_waybill_form_controller.dart';
import 'package:vaps_erp/features/purchasing_management/documents/purchase_return_waybill/presentation/provider/purchase_return_waybill_header_controller.dart';
import 'package:vaps_erp/features/sale_management/documents/sale_waybill/presentation/sale_waybill_form_screen.dart';
import 'package:vaps_erp/features/sale_management/documents/sale_waybill/presentation/sale_waybill_main_screen.dart';
import 'package:vaps_erp/features/products/presentation/components/product_picker_field.dart';
import 'package:vaps_erp/features/shared/popups/popup_alert.dart';
import 'package:vaps_erp/features/shared/rounded_buttons.dart';
import 'package:vaps_erp/features/warehouses/presentation/warehouse_picker_field.dart';

@RoutePage()
class PurchaseReturnWaybillFormScreen extends ConsumerStatefulWidget
    implements AutoRouteWrapper {
  const PurchaseReturnWaybillFormScreen({
    super.key,
    required this.state,
    this.qtyReadOnly = false,
    this.warnAccepted = false,
  });

  final PurchaseReturnWaybillFormState state;
  final bool qtyReadOnly;
  final bool warnAccepted;

  @override
  Widget wrappedRoute(BuildContext context) {
    return ProviderScope(
      overrides: [
        purchaseReturnWaybillFormControllerProvider.overrideWith(
          () => PurchaseReturnWaybillFormController(initValue: state),
        ),
      ],
      child: this,
    );
  }

  @override
  ConsumerState<PurchaseReturnWaybillFormScreen> createState() =>
      _PurchaseReturnWaybillFormsScreenState();
}

class _PurchaseReturnWaybillFormsScreenState
    extends ConsumerState<PurchaseReturnWaybillFormScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final _displayExtraInputs = ValueNotifier<bool>(false);
  late final QuantityPolicyController _policyController;

  @override
  initState() {
    _policyController = QuantityPolicyController(
      initialCount: _currState.qtyCount,
      balance: _currState.initialBalance,
      policy: _currState.policyValue,
      warnAccepted: widget.warnAccepted,
      onShowWarning: _showPolicyDialog,
    );

    _policyController.addListener(() {
      _notifier.setQuantity(
        _policyController.count,
      );
    });

    super.initState();
  }

  PurchaseReturnWaybillFormState get _currState =>
      ref.read(purchaseReturnWaybillFormControllerProvider);

  PurchaseReturnWaybillFormController get _notifier =>
      ref.read(purchaseReturnWaybillFormControllerProvider.notifier);

  Future<void> _showPolicyDialog() async {
    await openBlurredDialog<void>(
      context,
      barrierDismissible: false,
      child: PopupAlert.warn(
        title: 'Quantity Exceeds Available Balance',
        text: Text(
          _currState.policyValue.localize(context),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }

  @override
  void dispose() {
    _policyController.dispose();
    _displayExtraInputs.dispose();
    super.dispose();
  }

  bool _allowedMinPopShown = false;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final customer = ref
        .read(purchaseReturnWaybillHeaderControllerProvider)
        .customer;

    ref.listen(
      purchaseReturnWaybillFormControllerProvider.select(
        (s) => s.selectedUnit,
      ),
      (prev, next) {
        _policyController.updateBalance(_currState.recalcBalanceOnUnitChange);
      },
    );

    ref.listen<num>(
      purchaseReturnWaybillFormControllerProvider.select((s) => s.qtyCount),
      (prev, next) {
        if (next <= 0) {
          _allowedMinPopShown = false;
          return;
        }

        if (_allowedMinPopShown) return;
        final limit = _currState.minAllowedLimit;
        final isMinLevelEnabled = _currState.isMinLevelEnabled;

        if (isMinLevelEnabled && !_policyController.isOverBalance) {
          _allowedMinPopShown = true;

          openBlurredDialog<void>(
            context,
            barrierDismissible: false,
            child: PopupAlert.warn(
              title: 'Policy',
              text: DecimalText(
                limit,
                builder: (conxtext, text) {
                  return Text(
                    'The quantity exceeds the minimum allowed limit of $text.',
                    style: theme.textTheme.bodyMedium,
                  );
                },
              ),
            ),
          );
        }
      },
    );

    return Unfocus(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: theme.secondaryHeaderColor,
          automaticallyImplyLeading: false,
          centerTitle: true,
          leading: const CloseIconButton(),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 26),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Consumer(
                    builder: (_, WidgetRef ref, __) {
                      final unitCode = ref.watch(
                        purchaseReturnWaybillFormControllerProvider.select(
                          (state) => state.selectedUnit.unitCode,
                        ),
                      );

                      final totalQty = _currState.divideBalanceByCoef;
                      return DecimalText(
                        totalQty,
                        builder: (context, text) => Text(
                          '$text $unitCode',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: theme.colorScheme.primary,
                          ),
                        ),
                      );
                    },
                  ),
                  Row(
                    children: [
                      Icon(
                        Icons.shopping_basket_outlined,
                        size: 16,
                        color: theme.extension<BrandColors>()!.green.darken(10),
                      ),
                      const SizedBox(width: 4),
                      Consumer(
                        builder: (_, WidgetRef ref, __) {
                          ref.watch(
                            purchaseReturnWaybillFormControllerProvider.select(
                              (state) => state.selectedUnit,
                            ),
                          );

                          final addedQty = _currState.divideAddedQtyByCoef;
                          return DecimalText(
                            addedQty,
                            builder: (conxtext, text) {
                              return Text(
                                text,
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: theme.colorScheme.onSurface.withValues(
                                    alpha: .6,
                                  ),
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
          title: Text(
            'Product',
            style: TextStyle(color: theme.colorScheme.onSurface),
          ),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          child: Column(
            children: [
              Center(
                child: WindowsConstrainedLayout(
                  child: Form(
                    key: _formKey,
                    child: SurfaceContainer(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ProductPickerField(
                            enable: false,
                            initialValue: _currState.product,
                            onChanged: (_) {},
                          ),
                          _buildProductUnitField(),
                          _buildQuantityField(),
                          _buildPriceField(customer),
                          _buildDiscountField(),
                          if (_currState.product.partialNumberTracking)
                            BatchNumberPickerField(
                              initialValue: _currState.batch,
                              onChanged: _notifier.setBatch,
                            ),
                          if (_currState.product.isColorAndSizeTracking)
                            _buildColorAndSizeField()
                          else if (_currState.product.trackingByColor)
                            _buildColorField()
                          else if (_currState.product.trackingBySize)
                            _buildSizeField(),
                          const SizedBox(height: 8),
                          ToggleDetailsTile(_displayExtraInputs),
                          _buildDetailFields(),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: BottomSummoryRowsContainer(
          bottomButton: Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
            child: FilledButton(
              onPressed: () {
                if (_formKey.currentState?.validate() ?? false) {
                  return switch (widget.state == _currState) {
                    false => context.pop<PurchaseReturnWaybillFormState>(
                      _currState,
                    ),
                    _ => context.pop(),
                  };
                }
              },
              child: const Text('Apply'),
            ),
          ),
          child: Consumer(
            builder: (_, WidgetRef ref, __) {
              final state = ref.watch(
                purchaseReturnWaybillFormControllerProvider,
              );
              final subtotal = state.subTotal;
              final discountAmount = state.discountAmount;
              final totalTaxAmount = state.totalTaxAmount;
              final netAmount = state.netAmount;

              return BottomSummeryRows(
                subtotal: subtotal,
                discountAmount: discountAmount,
                totalTaxAmount: totalTaxAmount,
                netAmount: netAmount,
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildColorAndSizeField() {
    return Consumer(
      builder: (_, WidgetRef ref, __) {
        final merged = ref.watch(
          purchaseReturnWaybillFormControllerProvider.select(
            (state) => [...?state.colors, ...?state.sizes],
          ),
        );

        ref.watch(
          purchaseReturnWaybillFormControllerProvider.select(
            (state) => state.selectedUnit,
          ),
        );

        return ColorAndSizePickerField(
          initialValue: merged,
          policy: _currState.policyValue,
          queryParam: CountPerWarehouseParam(
            stockId: _currState.product.id,
            warehouseId: _currState.warehouse.id,
          ),
          unitCoefficient: _currState.selectedUnit.coefficient!,
          onChanged: (s) {
            _notifier.setColorAndSize(s);
            _policyController.updateCount(_currState.qtyCount);
          },
        );
      },
    );
  }

  Consumer _buildColorField() {
    return Consumer(
      builder: (_, WidgetRef ref, __) {
        final colors = ref.watch(
          purchaseReturnWaybillFormControllerProvider.select(
            (state) => state.colors,
          ),
        );

        ref.watch(
          purchaseReturnWaybillFormControllerProvider.select(
            (state) => state.selectedUnit,
          ),
        );

        return ColorsPickerField(
          initialValue: colors,
          policy: _currState.policyValue,
          queryParam: CountPerWarehouseParam(
            stockId: _currState.product.id,
            warehouseId: _currState.warehouse.id,
          ),
          unitCoefficient: _currState.selectedUnit.coefficient!,
          onChanged: (e) {
            _notifier.setColor(e);
            _policyController.updateCount(_currState.qtyCount);
          },
        );
      },
    );
  }

  Consumer _buildSizeField() {
    return Consumer(
      builder: (_, WidgetRef ref, __) {
        final sizes = ref.watch(
          purchaseReturnWaybillFormControllerProvider.select(
            (state) => state.sizes,
          ),
        );

        ref.watch(
          purchaseReturnWaybillFormControllerProvider.select(
            (state) => state.selectedUnit,
          ),
        );

        return SizesPickerField(
          initialValue: sizes,
          policy: _currState.policyValue,
          queryParam: CountPerWarehouseParam(
            stockId: _currState.product.id,
            warehouseId: _currState.warehouse.id,
          ),
          unitCoefficient: _currState.selectedUnit.coefficient!,
          onChanged: (e) {
            _notifier.setSize(e);
            _policyController.updateCount(_currState.qtyCount);
          },
        );
      },
    );
  }

  ValueListenableBuilder<bool> _buildDetailFields() {
    return ValueListenableBuilder(
      valueListenable: _displayExtraInputs,
      builder: (context, value, child) {
        return AnimatedExpanded(
          expand: value,
          child: Column(
            children: [
              AutoTextField(
                initialValue: _currState.comment,
                useClearAction: true,
                decoration: const InputDecoration(labelText: 'Comment'),
                onChanged: _notifier.setComment,
              ),
              WarehousePickerField(
                initialValue: _currState.warehouse,
                onChanged: (_) {},
                enabled: false,
              ),
              ProjectPickerField(
                initialValue: _currState.project,
                onChanged: _notifier.setProject,
              ),
              ResponsibilityCenterPickerField(
                initialValue: _currState.respCenter,
                onChanged: _notifier.setRespCenter,
              ),
            ],
          ),
        );
      },
    );
  }

  // todo: remove this fake permission
  final fakePricePermission = false;

  Widget _buildPriceField(Customer? customer) {
    return Consumer(
      builder: (context, ref, child) {
        ref.watch(
          purchaseReturnWaybillFormControllerProvider.select(
            (state) => state.selectedUnit,
          ),
        );

        final selectedPrice = ref.read(
          purchaseReturnWaybillFormControllerProvider.select(
            (state) => state.selectedPrice,
          ),
        );

        return NumberFormField(
          initialValue: selectedPrice,
          decoration: const InputDecoration(labelText: 'Price'),
          readOnly: !fakePricePermission,
          useClearAction: fakePricePermission,
          onChanged: _notifier.setPrice,
          validator: (value) {
            if (value?.trim().isEmpty == true) return 'Required field';
            return null;
          },
        );
      },
    );
  }

  Widget _buildQuantityField() {
    return QuantityCountField.line(
      controller: _policyController,
      allowDecimal: _currState.allowDecimal,
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return 'Required field';
        }
        final qty = num.tryParse(value.replaceAll(',', '')) ?? 0;
        if (qty <= 0) {
          return 'Quantity must be greater than zero';
        }
        return null;
      },
      readOnly: widget.qtyReadOnly,
      onChange: (v) async => _policyController.setValue(v),
    );
  }

  Widget _buildProductUnitField() {
    return Consumer(
      builder: (_, WidgetRef ref, __) {
        final selectUnit = ref.watch(
          purchaseReturnWaybillFormControllerProvider.select(
            (state) => state.selectedUnit,
          ),
        );
        return ProductUnitPickerField(
          initialValue: selectUnit,
          onChanged: _notifier.setUnit,
          units: _currState.product.units,
        );
      },
    );
  }

  Widget _buildDiscountField() {
    final subTotal = ref.watch(
      purchaseReturnWaybillFormControllerProvider.select(
        (state) => state.subTotal,
      ),
    );

    return ProductDiscountField(
      discountType: _currState.discountType,
      discountValue: _currState.discountValue,
      subTotal: subTotal,
      onTypeChanged: (value) {
        _notifier.setDiscountType(value);
      },
      onValueChanged: (value) {
        _notifier.setDiscountValue(value);
      },
    );
  }
}
