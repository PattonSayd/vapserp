import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_library/ui_library.dart';
import 'package:vaps_erp/core/extensions/string_extension.dart';
import 'package:vaps_erp/core/theme/extensions/module_icon_colors_extension.dart';

import 'package:vaps_erp/features/documents/batch_number/batch_number_picker_field.dart';
import 'package:vaps_erp/features/documents/components/botton_summery_rows.dart';
import 'package:vaps_erp/features/documents/components/color_and_size_picker_field.dart';
import 'package:vaps_erp/features/documents/components/number_form_field.dart';
import 'package:vaps_erp/features/documents/components/quantity_text_field.dart';
import 'package:vaps_erp/features/documents/components/toggle_details_tile.dart';
import 'package:vaps_erp/features/documents/count_per_warehouse/data/count_per_warehouse_param.dart';
import 'package:vaps_erp/features/documents/projects/project_picker_field.dart';
import 'package:vaps_erp/features/documents/responsibility_center/repsonsibility_center_picker_filed.dart';
import 'package:vaps_erp/features/sale_management/documents/sale_waybill/presentation/sale_waybill_form_screen.dart';
import 'package:vaps_erp/features/sale_management/documents/sale_waybill/presentation/sale_waybill_main_screen.dart';
import 'package:vaps_erp/features/products/presentation/components/product_picker_field.dart';
import 'package:vaps_erp/features/shared/check_circle_indocator.dart';
import 'package:vaps_erp/features/shared/popups/popup_alert.dart';
import 'package:vaps_erp/features/shared/rounded_buttons.dart';
import 'package:vaps_erp/features/stock_management/documents/product_transfer_slip/presentation/provider/product_transfer_slip_form_controller.dart';
import 'package:vaps_erp/features/warehouses/domain/warehouse.dart';
import 'package:vaps_erp/features/warehouses/presentation/warehouse_picker_field.dart';

@RoutePage()
class ProductTransferSlipFormScreen extends ConsumerStatefulWidget
    implements AutoRouteWrapper {
  const ProductTransferSlipFormScreen({
    super.key,
    required this.state,
    this.qtyReadOnly = false,
    this.warnAccepted = false,
    this.disableMovement,
    this.hasInboundIn = false,
  });

  final ProductTransferSlipFormState state;
  final StockMovementType? disableMovement;
  final bool qtyReadOnly;
  final bool warnAccepted;
  final bool hasInboundIn;

  @override
  Widget wrappedRoute(BuildContext context) {
    return ProviderScope(
      overrides: [
        productTransferSlipFormControllerProvider.overrideWith(
          () => ProductTransferSlipFormController(initValue: state),
        ),
      ],
      child: this,
    );
  }

  @override
  ConsumerState<ProductTransferSlipFormScreen> createState() =>
      _TransferExitWarehouseFormsScreenState();
}

class _TransferExitWarehouseFormsScreenState
    extends ConsumerState<ProductTransferSlipFormScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final _displayExtraInputs = ValueNotifier<bool>(false);
  late final QuantityPolicyController _policyController;

  @override
  initState() {
    _policyController = QuantityPolicyController(
      initialCount: _currState.qtyCount,
      balance: _currState.initialBalance,
      policy: _currState.movementType == StockMovementType.inbound
          ? WarehousePolicy.skip
          : _currState.policyValue,
      warnAccepted: widget.warnAccepted,
      onShowWarning: _showPolicyDialog,
    );

    super.initState();
  }

  ProductTransferSlipFormState get _currState =>
      ref.read(productTransferSlipFormControllerProvider);

  ProductTransferSlipFormController get _notifier =>
      ref.read(productTransferSlipFormControllerProvider.notifier);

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

  bool _allowedMinMaxPopShown = false;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    ref.listen(
      productTransferSlipFormControllerProvider.select(
        (s) => s.selectedUnit,
      ),
      (prev, next) {
        _policyController.updateBalance(_currState.recalcBalanceOnUnitChange);
      },
    );

    ref.listen(
      productTransferSlipFormControllerProvider.select(
        (state) => state.movementType,
      ),
      (prev, next) {
        // Reset the allowed min/max pop shown flag
        // when movement type changes
        _allowedMinMaxPopShown = false;

        _policyController.updatePolicy(
          next == StockMovementType.inbound
              ? WarehousePolicy.skip
              : _currState.policyValue,
        );
        _policyController.updateCount(0);
      },
    );

    ref.listen<num>(
      productTransferSlipFormControllerProvider.select(
        (s) => _currState.qtyCount,
      ),
      (prev, next) {
        if (next <= 0) {
          _allowedMinMaxPopShown = false;
          return;
        }

        if (_allowedMinMaxPopShown) return;

        if (_currState.movementType == StockMovementType.inbound) {
          final maxLimit = _currState.maxAllowedLimit;
          final isMaxLevelEnabled = _currState.isMaxLevelEnabled;

          if (isMaxLevelEnabled) {
            _allowedMinMaxPopShown = true;

            openBlurredDialog<void>(
              context,
              barrierDismissible: false,
              child: PopupAlert.warn(
                title: 'Policy',
                text: DecimalText(
                  maxLimit,
                  builder: (context, text) => Text(
                    'The maximum allowed quantity for this product is $text.',
                    style: theme.textTheme.bodyMedium,
                  ),
                ),
              ),
            );
          }
        }

        if (_currState.movementType == StockMovementType.outbound) {
          final minLimit = _currState.minAllowedLimit;
          final isMinLevelEnabled = _currState.isMinLevelEnabled;

          if (isMinLevelEnabled && !_policyController.isOverBalance) {
            _allowedMinMaxPopShown = true;

            openBlurredDialog<void>(
              context,
              barrierDismissible: false,
              child: PopupAlert.warn(
                title: 'Policy',
                text: DecimalText(
                  minLimit,
                  builder: (context, text) => Text(
                    'The quantity exceeds the minimum allowed limit of $text.',
                    style: theme.textTheme.bodyMedium,
                  ),
                ),
              ),
            );
          }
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
                        productTransferSlipFormControllerProvider.select(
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
                            productTransferSlipFormControllerProvider.select(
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
                          _buildPriceField(),
                          StockMovementTypePickerField(
                            initialValue: _currState.movementType,
                            onChanged: _notifier.setMovementType,
                            disable: widget.disableMovement,
                          ),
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
                  if (widget.hasInboundIn) {
                    openBlurredDialog<void>(
                      context,
                      barrierDismissible: false,
                      child: const PopupAlert.warn(
                        title: 'Invalid Movement Type',
                        text: Text(
                          'Outbound is not allowed: this product is already inbound.',
                          textAlign: TextAlign.center,
                        ),
                      ),
                    );
                    return;
                  }

                  return switch (widget.state != _currState) {
                    true => context.pop<ProductTransferSlipFormState>(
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
                productTransferSlipFormControllerProvider,
              );
              final subtotal = state.subTotal;
              final netAmount = state.netAmount;

              return BottomSummeryRows(
                subtotal: subtotal,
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
          productTransferSlipFormControllerProvider.select(
            (state) => [...?state.colors, ...?state.sizes],
          ),
        );

        ref.watch(
          productTransferSlipFormControllerProvider.select(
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
          productTransferSlipFormControllerProvider.select(
            (state) => state.colors,
          ),
        );

        ref.watch(
          productTransferSlipFormControllerProvider.select(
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
          productTransferSlipFormControllerProvider.select(
            (state) => state.sizes,
          ),
        );

        ref.watch(
          productTransferSlipFormControllerProvider.select(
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

  Widget _buildPriceField() {
    return Consumer(
      builder: (context, ref, child) {
        ref.watch(
          productTransferSlipFormControllerProvider.select(
            (state) => state.selectedUnit,
          ),
        );

        final movementType = ref.watch(
          productTransferSlipFormControllerProvider.select(
            (state) => state.movementType,
          ),
        );

        final selectedPrice = ref.read(
          productTransferSlipFormControllerProvider.select(
            (state) => state.selectedPrice,
          ),
        );

        return NumberFormField(
          readOnly: movementType == StockMovementType.inbound,
          initialValue: selectedPrice,
          decoration: const InputDecoration(labelText: 'Price'),
          useClearAction: true,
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
    return Consumer(
      builder: (_, WidgetRef ref, __) {
        return QuantityCountField.line(
          controller: _policyController,
          allowDecimal: _currState.allowDecimal,
          readOnly: widget.qtyReadOnly,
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
          onChange: (v) async => _notifier.setQuantity(v),
        );
      },
    );
  }

  Widget _buildProductUnitField() {
    return Consumer(
      builder: (_, WidgetRef ref, __) {
        final selectUnit = ref.watch(
          productTransferSlipFormControllerProvider.select(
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
}

class StockMovementTypePickerField extends ConsumerWidget {
  const StockMovementTypePickerField({
    super.key,
    required this.initialValue,
    required this.onChanged,
    this.disable,
  });

  final StockMovementType? initialValue;
  final ValueChanged<StockMovementType?> onChanged;
  final StockMovementType? disable;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ValueFormField<StockMovementType>(
      initialValue: initialValue,
      displayValue: (value) => value.localize(context).capitalize(),
      onChanged: onChanged,
      onTap: (context, value) {
        return openBottomSelection<StockMovementType>(
          context: context,
          isScrollControlled: true,
          routeName: 'StockMovementTypePickerFieldRoute',
          builder: (context) => SheetDataContainer(
            title: 'Movemente type',
            itemCount: 2,
            itemBuilder: (context, index) {
              final item = StockMovementType.values[index];
              final name = item.localize(context).capitalize();
              final isDisabled = disable == item;
              return ListTile(
                enabled: !isDisabled,
                title: Text(name),
                trailing: CheckCircleIndicator(
                  isSelected: value?.value == item.value,
                ),
                onTap: () => context.pop(item),
              );
            },
          ),
        );
      },
      decoration: const InputDecoration(
        labelText: 'Movement type',
        suffixIcon: Icon(Icons.arrow_drop_down),
      ),
    );
  }
}

enum StockMovementType {
  inbound(0),
  outbound(1);

  final int value;

  const StockMovementType(this.value);

  static StockMovementType fromValue(int value) {
    return StockMovementType.values.firstWhere(
      (e) => e.value == value,
      orElse: () => StockMovementType.inbound,
    );
  }

  // Localize the enum value
  String localize(BuildContext context) {
    return switch (this) {
      StockMovementType.inbound => 'Inbound',
      StockMovementType.outbound => 'Outbound',
    };
  }
}
