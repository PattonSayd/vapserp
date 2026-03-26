import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_library/ui_library.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/theme/extensions/module_icon_colors_extension.dart';

import 'package:vaps_erp/features/documents/components/botton_summery_rows.dart';
import 'package:vaps_erp/features/documents/components/number_form_field.dart';
import 'package:vaps_erp/features/documents/components/proiduct_discount_field.dart';
import 'package:vaps_erp/features/documents/components/toggle_details_tile.dart';
import 'package:vaps_erp/features/documents/fixed_asset/fixed_asset_picker_field.dart';
import 'package:vaps_erp/features/documents/projects/project_picker_field.dart';
import 'package:vaps_erp/features/documents/responsibility_center/repsonsibility_center_picker_filed.dart';
import 'package:vaps_erp/features/sale_management/documents/received_order/presentation/provider/fixed_asset_form_controller.dart';
import 'package:vaps_erp/features/sale_management/documents/sale_waybill/presentation/sale_waybill_form_screen.dart';
import 'package:vaps_erp/features/sale_management/documents/sale_waybill/presentation/sale_waybill_main_screen.dart';
import 'package:vaps_erp/features/shared/rounded_buttons.dart';
import 'package:vaps_erp/features/warehouses/presentation/warehouse_picker_field.dart';

@RoutePage()
class FixedAssetFormScreen extends ConsumerStatefulWidget
    implements AutoRouteWrapper {
  const FixedAssetFormScreen({
    super.key,
    required this.state,
    this.qtyReadOnly = false,
    this.warnAccepted = false,
  });

  final FixedAssetFormState state;
  final bool qtyReadOnly;
  final bool warnAccepted;

  @override
  Widget wrappedRoute(BuildContext context) {
    return ProviderScope(
      overrides: [
        fixedAssetFormControllerProvider.overrideWith(
          () => FixedAssetFormController(initValue: state),
        ),
      ],
      child: this,
    );
  }

  @override
  ConsumerState<FixedAssetFormScreen> createState() =>
      _FixedAssetFormsScreenState();
}

class _FixedAssetFormsScreenState extends ConsumerState<FixedAssetFormScreen> {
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

  FixedAssetFormState get _currState =>
      ref.read(fixedAssetFormControllerProvider);

  FixedAssetFormController get _notifier =>
      ref.read(fixedAssetFormControllerProvider.notifier);

  @override
  void dispose() {
    _qtyController.dispose();
    _displayExtraInputs.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    ref.listen(
      fixedAssetFormControllerProvider.select(
        (s) => s.selectedUnit,
      ),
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
                            fixedAssetFormControllerProvider.select(
                              (state) => state.selectedUnit,
                            ),
                          );

                          return DecimalText(
                            _currState.addedQty,
                            builder: (conxtext, text) {
                              return Text(
                                text,
                                style: theme.textTheme.bodyLarge?.copyWith(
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
            'Fixed asset',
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
                          FixedAssetPickerField(
                            initialValue: _currState.fixedAsset,
                            onChanged: _notifier.setFixedAsset,
                          ),
                          _buildProductUnitField(),
                          _buildQuantityField(),
                          _buildPriceField(),
                          _buildDiscountField(),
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
                    false => context.pop<FixedAssetFormState>(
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
                fixedAssetFormControllerProvider,
              );
              final subtotal = state.subTotal;
              final discountAmount = state.discountAmount;
              final netAmount = state.netAmount;

              return BottomSummeryRows(
                subtotal: subtotal,
                discountAmount: discountAmount,
                netAmount: netAmount,
              );
            },
          ),
        ),
      ),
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

  final fakePricePermission = false;

  Widget _buildPriceField() {
    return Consumer(
      builder: (context, ref, child) {
        final price = ref.watch(
          fixedAssetFormControllerProvider.select(
            (state) => state.selectedPrice,
          ),
        );

        return NumberFormField(
          initialValue: price,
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
      onChanged: (value) async {
        _notifier.setQuantity(value);
      },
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
      decoration: const InputDecoration(
        labelText: 'Quantity',
      ),
    );
  }

  Widget _buildProductUnitField() {
    return Consumer(
      builder: (_, WidgetRef ref, __) {
        ref.watch(
          fixedAssetFormControllerProvider.select(
            (state) => state.fixedAsset,
          ),
        );

        return ValueFormField<NameRefDto>(
          key: ValueKey(_currState.selectedUnit?.id),
          validator: (value) => value == null ? 'Required field' : null,
          initialValue: _currState.selectedUnit,
          displayValue: (value) => value.name,
          onTap: (context, value) {
            return null;
          },
          decoration: const InputDecoration(
            enabled: false,
            labelText: 'Unit',
          ),
        );
      },
    );
  }

  Widget _buildDiscountField() {
    final subTotal = ref.watch(
      fixedAssetFormControllerProvider.select(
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
