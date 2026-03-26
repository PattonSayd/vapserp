import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_library/ui_library.dart';
import 'package:vaps_erp/core/theme/extensions/module_icon_colors_extension.dart';

import 'package:vaps_erp/features/documents/batch_number/batch_number_picker_field.dart';
import 'package:vaps_erp/features/documents/components/botton_summery_rows.dart';
import 'package:vaps_erp/features/documents/components/color_and_size_picker_field.dart';
import 'package:vaps_erp/features/documents/components/number_form_field.dart';
import 'package:vaps_erp/features/documents/components/toggle_details_tile.dart';
import 'package:vaps_erp/features/documents/count_per_warehouse/data/count_per_warehouse_param.dart';
import 'package:vaps_erp/features/documents/expenses/expenses_picker_field.dart';
import 'package:vaps_erp/features/documents/projects/project_picker_field.dart';
import 'package:vaps_erp/features/documents/responsibility_center/repsonsibility_center_picker_filed.dart';
import 'package:vaps_erp/features/sale_management/documents/sale_waybill/presentation/sale_waybill_form_screen.dart';
import 'package:vaps_erp/features/sale_management/documents/sale_waybill/presentation/sale_waybill_main_screen.dart';
import 'package:vaps_erp/features/products/presentation/components/product_picker_field.dart';
import 'package:vaps_erp/features/shared/popups/popup_alert.dart';
import 'package:vaps_erp/features/shared/rounded_buttons.dart';
import 'package:vaps_erp/features/stock_management/documents/count_entry_warehouse/presentation/provider/count_entry_warehouse_form_controller.dart';
import 'package:vaps_erp/features/warehouses/domain/warehouse.dart';
import 'package:vaps_erp/features/warehouses/presentation/warehouse_picker_field.dart';

@RoutePage()
class CountEntryWarehouseFormScreen extends ConsumerStatefulWidget
    implements AutoRouteWrapper {
  const CountEntryWarehouseFormScreen({
    super.key,
    required this.state,
    this.qtyReadOnly = false,
  });

  final CountEntryWarehouseFormState state;
  final bool qtyReadOnly;

  @override
  Widget wrappedRoute(BuildContext context) {
    return ProviderScope(
      overrides: [
        countEntryWarehouseFormControllerProvider.overrideWith(
          () => CountEntryWarehouseFormController(initValue: state),
        ),
      ],
      child: this,
    );
  }

  @override
  ConsumerState<CountEntryWarehouseFormScreen> createState() =>
      _WarehouseEntyFormsScreenState();
}

class _WarehouseEntyFormsScreenState
    extends ConsumerState<CountEntryWarehouseFormScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final _displayExtraInputs = ValueNotifier<bool>(false);
  late final TextEditingController _qtyController;

  @override
  initState() {
    _qtyController = TextEditingController(
      text: widget.state.qtyCount.toString(),
    );

    super.initState();
  }

  CountEntryWarehouseFormState get _currState =>
      ref.read(countEntryWarehouseFormControllerProvider);

  CountEntryWarehouseFormController get _notifier =>
      ref.read(countEntryWarehouseFormControllerProvider.notifier);

  @override
  void dispose() {
    _displayExtraInputs.dispose();
    _qtyController.dispose();
    super.dispose();
  }

  bool _allowedMAxPopShown = false;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    ref.listen<num>(
      countEntryWarehouseFormControllerProvider.select((s) => s.qtyCount),
      (prev, next) {
        if (next <= 0) {
          _allowedMAxPopShown = false;
          return;
        }

        if (_allowedMAxPopShown) return;

        final limit = _currState.maxAllowedLimit;
        final isMaxLevelEnabled = _currState.isMaxLevelEnabled;

        if (isMaxLevelEnabled) {
          _allowedMAxPopShown = true;

          openBlurredDialog<void>(
            context,
            barrierDismissible: false,
            child: PopupAlert.warn(
              title: 'Policy',
              text: DecimalText(
                limit,
                builder: (conxtext, text) {
                  return Text(
                    'The maximum allowed quantity for this product is $text.',
                    style: theme.textTheme.bodyMedium,
                  );
                },
              ),
            ),
          );
        }
      },
    );

    ref.listen(
      countEntryWarehouseFormControllerProvider.select((s) => s.selectedUnit),
      (prev, next) => _qtyController.text = '0',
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
                        countEntryWarehouseFormControllerProvider.select(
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
                            countEntryWarehouseFormControllerProvider.select(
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
                    false => context.pop<CountEntryWarehouseFormState>(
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
                countEntryWarehouseFormControllerProvider,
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
          countEntryWarehouseFormControllerProvider.select(
            (state) => [...?state.colors, ...?state.sizes],
          ),
        );

        ref.watch(
          countEntryWarehouseFormControllerProvider.select(
            (state) => state.selectedUnit,
          ),
        );

        return ColorAndSizePickerField(
          initialValue: merged,
          policy: WarehousePolicy.skip,
          queryParam: CountPerWarehouseParam(
            stockId: _currState.product.id,
            warehouseId: _currState.warehouse.id,
          ),
          unitCoefficient: _currState.selectedUnit.coefficient!,
          onChanged: (s) {
            _notifier.setColorAndSize(s);
            _qtyController.text = _currState.qtyCount.toString();
          },
        );
      },
    );
  }

  Consumer _buildColorField() {
    return Consumer(
      builder: (_, WidgetRef ref, __) {
        final colors = ref.watch(
          countEntryWarehouseFormControllerProvider.select(
            (state) => state.colors,
          ),
        );

        ref.watch(
          countEntryWarehouseFormControllerProvider.select(
            (state) => state.selectedUnit,
          ),
        );

        return ColorsPickerField(
          initialValue: colors,
          policy: WarehousePolicy.skip,
          queryParam: CountPerWarehouseParam(
            stockId: _currState.product.id,
            warehouseId: _currState.warehouse.id,
          ),
          unitCoefficient: _currState.selectedUnit.coefficient!,
          onChanged: (e) {
            _notifier.setColor(e);
            _qtyController.text = _currState.qtyCount.toString();
          },
        );
      },
    );
  }

  Consumer _buildSizeField() {
    return Consumer(
      builder: (_, WidgetRef ref, __) {
        final sizes = ref.watch(
          countEntryWarehouseFormControllerProvider.select(
            (state) => state.sizes,
          ),
        );

        ref.watch(
          countEntryWarehouseFormControllerProvider.select(
            (state) => state.selectedUnit,
          ),
        );

        return SizesPickerField(
          initialValue: sizes,
          policy: WarehousePolicy.skip,
          queryParam: CountPerWarehouseParam(
            stockId: _currState.product.id,
            warehouseId: _currState.warehouse.id,
          ),
          unitCoefficient: _currState.selectedUnit.coefficient!,
          onChanged: (e) {
            _notifier.setSize(e);
            _qtyController.text = _currState.qtyCount.toString();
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
              ExpensesPickerField(
                initialValue: _currState.expenses,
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
          countEntryWarehouseFormControllerProvider.select(
            (state) => state.selectedUnit,
          ),
        );

        final selectedPrice = ref.read(
          countEntryWarehouseFormControllerProvider.select(
            (state) => state.selectedPrice,
          ),
        );

        return NumberFormField(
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
    return NumberFormField(
      controller: _qtyController,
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
      onChanged: (value) async {
        _notifier.setQuantity(value);
      },
      readOnly: widget.qtyReadOnly,
      decoration: const InputDecoration(
        labelText: 'Quantity',
      ),
    );
  }

  Widget _buildProductUnitField() {
    return Consumer(
      builder: (_, WidgetRef ref, __) {
        final selectUnit = ref.watch(
          countEntryWarehouseFormControllerProvider.select(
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
