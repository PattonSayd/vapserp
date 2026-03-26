import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_library/ui_library.dart';
import 'package:vaps_erp/core/extensions/num_extension.dart';
import 'package:vaps_erp/core/theme/extensions/module_icon_colors_extension.dart';

import 'package:vaps_erp/features/auth/presentation/providers/auth_state_provider.dart';
import 'package:vaps_erp/features/currencies/currency_provider.dart';
import 'package:vaps_erp/features/currencies/doimain/currency.dart';
import 'package:vaps_erp/features/documents/batch_number/batch_number_picker_field.dart';
import 'package:vaps_erp/features/documents/components/botton_summery_rows.dart';
import 'package:vaps_erp/features/documents/components/color_and_size_picker_field.dart';
import 'package:vaps_erp/features/documents/components/number_form_field.dart';
import 'package:vaps_erp/features/documents/components/quantity_text_field.dart';
import 'package:vaps_erp/features/documents/components/selection_count_sheet.dart';
import 'package:vaps_erp/features/documents/components/proiduct_discount_field.dart';
import 'package:vaps_erp/features/documents/components/toggle_details_tile.dart';
import 'package:vaps_erp/features/documents/count_per_warehouse/count_per_warehouse_provider.dart';
import 'package:vaps_erp/features/documents/count_per_warehouse/data/count_per_warehouse_param.dart';
import 'package:vaps_erp/features/documents/models/count_by_item.dart';
import 'package:vaps_erp/features/documents/projects/project_picker_field.dart';
import 'package:vaps_erp/features/documents/responsibility_center/repsonsibility_center_picker_filed.dart';
import 'package:vaps_erp/features/sale_management/documents/sale_waybill/presentation/provider/sale_waybill_form_controller.dart';
import 'package:vaps_erp/features/sale_management/documents/sale_waybill/presentation/sale_waybill_main_screen.dart';
import 'package:vaps_erp/features/products/domain/entities/product_unit_card.dart';
import 'package:vaps_erp/features/products/presentation/components/product_picker_field.dart';
import 'package:vaps_erp/features/shared/check_circle_indocator.dart';
import 'package:vaps_erp/features/shared/popups/popup_alert.dart';
import 'package:vaps_erp/features/shared/rounded_buttons.dart';
import 'package:vaps_erp/features/shared/show_loading.dart';
import 'package:vaps_erp/features/warehouses/domain/warehouse.dart';
import 'package:vaps_erp/features/warehouses/presentation/warehouse_picker_field.dart';

@RoutePage()
class SaleWaybillFormScreen extends ConsumerStatefulWidget
    implements AutoRouteWrapper {
  const SaleWaybillFormScreen({
    super.key,
    required this.state,
    this.qtyReadOnly = false,
    this.warnAccepted = false,
  });

  final SaleWaybillFormState state;
  final bool qtyReadOnly;
  final bool warnAccepted;

  @override
  Widget wrappedRoute(BuildContext context) {
    return ProviderScope(
      overrides: [
        saleWaybillFormControllerProvider.overrideWith(
          () => SaleWaybillFormController(initValue: state),
        ),
      ],
      child: this,
    );
  }

  @override
  ConsumerState<SaleWaybillFormScreen> createState() =>
      _SaleWaybillFormsScreenState();
}

class _SaleWaybillFormsScreenState
    extends ConsumerState<SaleWaybillFormScreen> {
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

  SaleWaybillFormState get _currState =>
      ref.read(saleWaybillFormControllerProvider);

  SaleWaybillFormController get _notifier =>
      ref.read(saleWaybillFormControllerProvider.notifier);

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

    ref.listen(
      saleWaybillFormControllerProvider.select(
        (s) => s.selectedUnit,
      ),
      (prev, next) {
        _policyController.updateBalance(_currState.recalcBalanceOnUnitChange);
      },
    );

    ref.listen<num>(
      saleWaybillFormControllerProvider.select((s) => s.qtyCount),
      (prev, next) {
        if (next <= 0) {
          _allowedMinPopShown = false;
          return;
        }

        if (_allowedMinPopShown) return;
        final limit = _currState.minAllowedLimit;

        if (next > limit && !_policyController.isOverBalance) {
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
                        saleWaybillFormControllerProvider.select(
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
                            saleWaybillFormControllerProvider.select(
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
                    false => context.pop<SaleWaybillFormState>(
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
              final state = ref.watch(saleWaybillFormControllerProvider);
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
          saleWaybillFormControllerProvider.select(
            (state) => [...?state.colors, ...?state.sizes],
          ),
        );

        ref.watch(
          saleWaybillFormControllerProvider.select(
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
          saleWaybillFormControllerProvider.select((state) => state.colors),
        );

        ref.watch(
          saleWaybillFormControllerProvider.select(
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
          saleWaybillFormControllerProvider.select((state) => state.sizes),
        );

        ref.watch(
          saleWaybillFormControllerProvider.select(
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

  Widget _buildPriceField() {
    return Consumer(
      builder: (context, ref, child) {
        ref.watch(
          saleWaybillFormControllerProvider.select(
            (state) => state.selectedUnit,
          ),
        );

        final selectedPrice = ref.read(
          saleWaybillFormControllerProvider.select(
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
          saleWaybillFormControllerProvider.select(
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
      saleWaybillFormControllerProvider.select((state) => state.subTotal),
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

enum StockDiscountType {
  amount(0),
  percent(1),
  gift(2);

  final int value;

  const StockDiscountType(this.value);

  static StockDiscountType fromValue(int value) {
    return StockDiscountType.values.firstWhere(
      (e) => e.value == value,
      orElse: () => throw ArgumentError('Unsupported type: $value'),
    );
  }

  String localize(BuildContext context) {
    return switch (this) {
      StockDiscountType.amount => 'Amount',
      StockDiscountType.percent => 'Percent',
      StockDiscountType.gift => 'Gift',
    };
  }
}

class ProductUnitPickerField extends ConsumerWidget {
  const ProductUnitPickerField({
    super.key,
    this.initialValue,
    required this.onChanged,
    required this.units,
  });

  final List<ProductUnitCard> units;
  final ProductUnitCard? initialValue;
  final ValueChanged<ProductUnitCard?> onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ValueFormField<ProductUnitCard>(
      key: ValueKey(initialValue?.id),
      validator: (value) => value == null ? 'Required field' : null,
      enabled: initialValue != null,
      initialValue: initialValue,
      displayValue: (value) => value.unitCode,
      onChanged: onChanged,
      onTap: (context, value) {
        return openBottomSelection<ProductUnitCard>(
          context: context,
          isScrollControlled: true,
          routeName: 'ProductUnitPickerFieldRoute',
          builder: (context) => SheetDataContainer(
            title: 'Select Unit',
            itemCount: units.length,
            itemBuilder: (context, index) {
              final item = units[index];
              return ListTile(
                title: Text(item.unitCode),
                trailing: CheckCircleIndicator(
                  isSelected: value?.id == item.id,
                ),
                onTap: () => context.pop(item),
              );
            },
          ),
        );
      },
      decoration: InputDecoration(
        enabled: initialValue != null,
        labelText: 'Unit',
        suffixIcon: const Icon(Icons.arrow_drop_down),
      ),
    );
  }
}

class ColorsPickerField extends ConsumerStatefulWidget {
  const ColorsPickerField({
    super.key,
    this.initialValue,
    required this.onChanged,
    required this.queryParam,
    required this.unitCoefficient,
    required this.policy,
  });

  final ValueChanged<List<CountByItem>> onChanged;
  final List<CountByItem>? initialValue;
  final CountPerWarehouseParam queryParam;
  final double unitCoefficient;
  final WarehousePolicy policy;

  @override
  ConsumerState<ColorsPickerField> createState() => _ColorsPickerFieldState();
}

class _ColorsPickerFieldState extends ConsumerState<ColorsPickerField> {
  // static final fakaData = [
  //   const CountPerWarehouse(
  //     id: '10',
  //     name: 'green',
  //     totalIn: 4,
  //     totalOut: 5,
  //     balance: 6.4345,
  //   ),
  //   const CountPerWarehouse(
  //     id: '11',
  //     name: 'Red',
  //     totalIn: 2,
  //     totalOut: 4,
  //     balance: 4.5,
  //   ),
  //   const CountPerWarehouse(
  //     id: '12',
  //     name: 'Yellow',
  //     totalIn: 3,
  //     totalOut: 6,
  //     balance: 8,
  //   ),
  // ];

  final _fieldKey = GlobalKey<FormFieldState<List<CountByItem>?>>();
  @override
  void initState() {
    colorListener.read();
    super.initState();
  }

  late final colorListener = ref.listenManual(
    fireImmediately: true,
    colorCountsPerWarehouseProvider(
      param: widget.queryParam,
    ),
    (prev, next) {
      prev?.whenOrNull(
        skipLoadingOnRefresh: false,
        loading: () => context.pop(),
      );
      next.whenOrNull(
        skipLoadingOnRefresh: false,
        loading: () => WidgetsBinding.instance.addPostFrameCallback((_) {
          showLoading(context);
        }),
        data: (data) async {
          final res = await openBottomSelection<List<CountByItem>?>(
            routeName: 'ColorsPickerFieldRoute',
            context: context,
            isScrollControlled: true,
            builder: (context) => SelectionCountSheet(
              policy: widget.policy,
              initialValue: widget.initialValue,
              title: 'Select Colors',
              data: data
                  .map(
                    (e) => e.mergeCoef(widget.unitCoefficient),
                  )
                  .toList(),
            ),
          );

          if (res != null) {
            widget.onChanged(res);
          }
        },
      );
    },
  );

  @override
  void didUpdateWidget(covariant ColorsPickerField oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.initialValue != widget.initialValue) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        _fieldKey.currentState?.didChange(widget.initialValue);
      });
    }
  }

  @override
  dispose() {
    colorListener.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return FormField<List<CountByItem>?>(
      key: _fieldKey,
      initialValue: widget.initialValue,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'This field is required';
        }
        return null;
      },
      builder: (state) {
        final value = state.value;
        return GestureDetector(
          onTap: () async {
            ref.invalidate(colorCountsPerWarehouseProvider);
          },
          child: InputDecorator(
            isEmpty: value == null || value.isEmpty,
            isFocused: false,
            decoration: InputDecoration(
              enabled: true,
              labelText: 'Color',
              errorText: state.errorText,
              suffixIcon: const Icon(Icons.arrow_drop_down),
            ),
            child: Text(
              value?.map((e) => '${e.name}-${e.count}').join(', ') ?? '',
              style: theme.textTheme.bodyLarge,
            ),
          ),
        );
      },
    );
  }
}

class SizesPickerField extends ConsumerStatefulWidget {
  const SizesPickerField({
    super.key,
    this.initialValue,
    required this.onChanged,
    required this.queryParam,
    required this.unitCoefficient,
    required this.policy,
  });

  final ValueChanged<List<CountByItem>> onChanged;
  final List<CountByItem>? initialValue;
  final CountPerWarehouseParam queryParam;
  final double unitCoefficient;
  final WarehousePolicy policy;

  @override
  ConsumerState<SizesPickerField> createState() => _SizesPickerFieldState();
}

class _SizesPickerFieldState extends ConsumerState<SizesPickerField> {
  final _fieldKey = GlobalKey<FormFieldState<List<CountByItem>?>>();
  @override
  void initState() {
    sizeListener.read();
    super.initState();
  }

  late final sizeListener = ref.listenManual(
    fireImmediately: true,
    sizeCountsPerWarehouseProvider(
      param: widget.queryParam,
    ),
    (prev, next) {
      prev?.whenOrNull(
        skipLoadingOnRefresh: false,
        loading: () => context.pop(),
      );
      next.whenOrNull(
        skipLoadingOnRefresh: false,
        loading: () => WidgetsBinding.instance.addPostFrameCallback((_) {
          showLoading(context);
        }),
        data: (data) async {
          final res = await openBottomSelection<List<CountByItem>?>(
            routeName: 'SizesPickerFieldRoute',
            context: context,
            isScrollControlled: true,
            builder: (context) => SelectionCountSheet(
              policy: widget.policy,
              initialValue: widget.initialValue,
              title: 'Select Sizes',
              data: data
                  .map(
                    (e) => e.mergeCoef(widget.unitCoefficient),
                  )
                  .toList(),
            ),
          );

          if (res != null) {
            widget.onChanged(res);
          }
        },
      );
    },
  );

  @override
  void didUpdateWidget(covariant SizesPickerField oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.initialValue != widget.initialValue) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        _fieldKey.currentState?.didChange(widget.initialValue);
      });
    }
  }

  @override
  dispose() {
    sizeListener.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return FormField<List<CountByItem>?>(
      key: _fieldKey,
      initialValue: widget.initialValue,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'This field is required';
        }
        return null;
      },
      builder: (state) {
        final value = state.value;
        return GestureDetector(
          onTap: () async {
            ref.invalidate(sizeCountsPerWarehouseProvider);
          },
          child: InputDecorator(
            isEmpty: value == null || value.isEmpty,
            isFocused: false,
            decoration: InputDecoration(
              enabled: true,
              labelText: 'Size',
              errorText: state.errorText,
              suffixIcon: const Icon(Icons.arrow_drop_down),
            ),
            child: Text(
              value?.map((e) => '${e.name}-${e.count}').join(', ') ?? '',
              style: theme.textTheme.bodyLarge,
            ),
          ),
        );
      },
    );
  }
}

class DecimalTextField extends ConsumerStatefulWidget {
  const DecimalTextField({
    super.key,
    this.initialValue,
    this.decoration,
    this.onChanged,
    this.validator,
    this.useClearAction = true,
    this.maxValue,
    this.controller,
    this.readOnly = false,
    this.enabled = true,
    this.textAlign = TextAlign.start,
    this.allowDecimal = true,
  }) : assert(
         initialValue == null || controller == null,
         'Cannot provide both initialValue and controller',
       );

  final String? initialValue;
  final InputDecoration? decoration;
  final ValueChanged<String>? onChanged;
  final FormFieldValidator<String>? validator;
  final TextEditingController? controller;
  final bool useClearAction;
  final double? maxValue;
  final bool readOnly;
  final bool enabled;
  final TextAlign textAlign;
  final bool allowDecimal;

  @override
  ConsumerState<DecimalTextField> createState() => _DecimalTextFieldState();
}

class _DecimalTextFieldState extends ConsumerState<DecimalTextField> {
  TextEditingController? _internalController;
  bool _hasFormattedInitialValue = false;

  TextEditingController get _effectiveController =>
      widget.controller ?? _internalController!;

  @override
  void initState() {
    super.initState();
    if (widget.controller == null) {
      _internalController = TextEditingController();
    }
  }

  @override
  void dispose() {
    _internalController?.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(DecimalTextField oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.initialValue != oldWidget.initialValue) {
      _hasFormattedInitialValue = false;
    }
  }

  String _formatValue(String raw, int decimalPlaces) {
    if (raw.isEmpty) return '';
    final value = num.tryParse(raw);
    return value != null ? value.toFixedOrInt(decimalPlaces) : raw;
  }

  void _initializeValue(int decimalPlaces) {
    if (_hasFormattedInitialValue) return;

    final initialText = widget.initialValue ?? _effectiveController.text;
    if (initialText.isEmpty) return;

    final formatted = _formatValue(initialText, decimalPlaces);
    if (formatted == _effectiveController.text) {
      _hasFormattedInitialValue = true;
      return;
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _effectiveController.value = TextEditingValue(
        text: formatted,
        selection: TextSelection.collapsed(offset: formatted.length),
      );
      _hasFormattedInitialValue = true;
    });
  }

  List<TextInputFormatter> _buildFormatters(int decimalPlaces) {
    return [
      CommaToDotFormatter(),
      QuantityFormatter(),
      if (!widget.allowDecimal) FilteringTextInputFormatter.digitsOnly,
      DecimalFixedFormatter(decimalPlaces: decimalPlaces),
      if (widget.maxValue != null) MaxValueFormatter(widget.maxValue!),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final decimalPlaces =
        ref.read(currentUserStateProvider).value?.settings?.decimalPlaces ?? 2;

    _initializeValue(decimalPlaces);

    return AutoTextField(
      controller: _effectiveController,
      textAlign: widget.textAlign,
      useClearAction: widget.useClearAction,
      decoration: widget.decoration,
      enabled: widget.enabled,
      enableInteractiveSelection: !widget.readOnly,
      keyboardType: TextInputType.numberWithOptions(
        decimal: widget.allowDecimal,
      ),
      inputFormatters: _buildFormatters(decimalPlaces),
      onChanged: widget.onChanged,
      validator: widget.validator,
    );
  }
}

class DecimalText extends ConsumerWidget {
  const DecimalText(
    this.value, {
    required this.builder,
    super.key,
  });

  final num value;
  final Widget Function(
    BuildContext conxtext,
    String text,
  )
  builder;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(currentUserStateProvider).value?.settings;
    final formated = settings != null
        ? settings.toFixedString(value)
        : value.toFixedOrInt();
    return builder(context, formated);
  }
}

class CurrencySymbolText extends ConsumerWidget {
  const CurrencySymbolText(
    this.value, {
    super.key,
    required this.builder,
  });

  final num value;
  final Widget Function(
    BuildContext context,
    String text,
    Currency currency,
  )
  builder;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final current = ref.watch(currentCurrencyProvider);

    return DecimalText(
      value,
      builder: (context, text) {
        return builder(context, text, current);
      },
    );
  }
}
