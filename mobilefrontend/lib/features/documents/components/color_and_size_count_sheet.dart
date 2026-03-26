import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:ui_library/ui_library.dart';

import 'package:vaps_erp/features/documents/components/quantity_text_field.dart';
import 'package:vaps_erp/features/documents/count_per_warehouse/domain/count_per_warehouse.dart';
import 'package:vaps_erp/features/documents/models/count_by_item.dart';
import 'package:vaps_erp/features/sale_management/documents/sale_waybill/presentation/sale_waybill_form_screen.dart';
import 'package:vaps_erp/features/sale_management/documents/sale_waybill/presentation/sale_waybill_main_screen.dart';
import 'package:vaps_erp/features/product_catalog/components/product_catalog_grid_veiw.dart';
import 'package:vaps_erp/features/shared/appbar/modal_appbar.dart';
import 'package:vaps_erp/features/shared/popups/popup_alert.dart';
import 'package:vaps_erp/features/warehouses/domain/warehouse.dart';

class _ColorAndSizeCountController extends ValueNotifier<List<CountByItem>> {
  _ColorAndSizeCountController(super.value);

  num countOf({
    required String colorId,
    required String sizeId,
  }) {
    final colorIndex = value.indexWhere((e) => e.id == colorId);
    if (colorIndex < 0) return 0;

    final sizeIndex = value.indexWhere((e) => e.id == sizeId);
    if (sizeIndex < 0) return 0;

    // count одинаковый, можно вернуть любой
    return value[colorIndex].count;
  }

  void _setOne({
    required String id,
    required String name,
    required num count,
  }) {
    final mutable = List<CountByItem>.from(value);
    final index = mutable.indexWhere((e) => e.id == id);

    if (count <= 0) {
      if (index >= 0) mutable.removeAt(index);
      value = mutable;
      return;
    }

    final newItem = CountByItem(id: id, name: name, count: count);

    if (index >= 0) {
      mutable[index] = newItem;
    } else {
      mutable.add(newItem);
    }

    value = mutable;
  }

  void setCount({
    required String colorId,
    required String colorName,
    required String sizeId,
    required String sizeName,
    required num count,
  }) {
    _setOne(id: colorId, name: colorName, count: count);
    _setOne(id: sizeId, name: sizeName, count: count);
  }
}

class ColorAndSizeSelectionCountSheet extends StatefulWidget {
  const ColorAndSizeSelectionCountSheet({
    super.key,
    required this.title,
    required this.data,
    required this.policy,
    this.initialValue,
  });

  final String title;
  final List<ColorSizePerWarehouse> data;
  final WarehousePolicy policy;
  final List<CountByItem>? initialValue;

  @override
  State<ColorAndSizeSelectionCountSheet> createState() =>
      _ColorAndSizeSelectionCountSheetState();
}

class _ColorAndSizeSelectionCountSheetState
    extends State<ColorAndSizeSelectionCountSheet> {
  late final _ColorAndSizeCountController _state;

  @override
  void initState() {
    super.initState();
    _state = _ColorAndSizeCountController(
      widget.initialValue ?? const <CountByItem>[],
    );
  }

  @override
  void dispose() {
    _state.dispose();
    super.dispose();
  }

  void _onTextChange(ColorSizePerWarehouse item, num newCount) {
    _state.setCount(
      colorId: item.colorId,
      colorName: item.colorName,
      sizeId: item.sizeId,
      sizeName: item.sizeName,
      count: newCount,
    );
  }

  @override
  Widget build(BuildContext context) {
    final data = widget.data;

    return Unfocus(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              ModalAppBar(
                title: widget.title,
                onClose: () => context.pop(),
              ),
              Flexible(
                child: SurfaceContainer(
                  padding: EdgeInsets.zero,
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: data.length,
                    itemBuilder: (context, index) {
                      final item = data[index];

                      return ValueListenableBuilder<List<CountByItem>>(
                        valueListenable: _state,
                        builder: (context, _, __) {
                          final currentCount = _state.countOf(
                            colorId: item.colorId,
                            sizeId: item.sizeId,
                          );

                          final hasAnySelected = _state.value.isNotEmpty;
                          final isThisSelected = currentCount > 0;

                          return _ColorAndSizeCountRow(
                            key: ValueKey('${item.colorId}-${item.sizeId}'),
                            item: item,
                            policy: widget.policy,
                            initialCount: currentCount,
                            enabled: !hasAnySelected || isThisSelected,
                            onTextChange: (count) => _onTextChange(item, count),
                          );
                        },
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: SafeArea(
            child: FilledButton(
              onPressed: () {
                context.pop(_state.value);
              },
              child: const Text('Done'),
            ),
          ),
        ),
      ),
    );
  }
}

class _ColorAndSizeCountRow extends StatefulWidget {
  const _ColorAndSizeCountRow({
    super.key,
    required this.item,
    required this.policy,
    required this.initialCount,
    required this.onTextChange,
    required this.enabled,
  });

  final ColorSizePerWarehouse item;
  final WarehousePolicy policy;
  final num initialCount;
  final ValueChanged<num> onTextChange;
  final bool enabled;

  @override
  State<_ColorAndSizeCountRow> createState() => _ColorAndSizeCountRowState();
}

class _ColorAndSizeCountRowState extends State<_ColorAndSizeCountRow> {
  late final QuantityPolicyController _policyController;

  @override
  void initState() {
    _policyController = QuantityPolicyController(
      initialCount: widget.initialCount,
      balance: widget.item.balance,
      policy: widget.policy,
      onShowWarning: _showPolicyDialog,
    );

    _policyController.addListener(() {
      widget.onTextChange(_policyController.count);
    });

    super.initState();
  }

  @override
  void dispose() {
    _policyController.dispose();
    super.dispose();
  }

  Future<void> _showPolicyDialog() async {
    await openBlurredDialog<void>(
      context,
      barrierDismissible: false,
      child: PopupAlert.warn(
        title: 'Quantity Exceeds Available Balance',
        text: Text(widget.policy.localize(context)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: AnimatedBuilder(
        animation: _policyController,
        builder: (context, _) {
          return Row(
            children: [
              Expanded(
                child: DecimalText(
                  widget.item.balance,
                  builder: (conxtext, text) => Text(
                    '${widget.item.colorName}/${widget.item.sizeName} - $text',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodyLarge,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              StepperButton.filled(
                icon: Icons.remove,
                enabled: widget.enabled && _policyController.canDecrement,
                onTap: () async {
                  _policyController.decrement();
                },
              ),
              SizedBox(
                width: 70,
                height: 36,
                child: QuantityCountField.compact(
                  readOnly: !widget.enabled,
                  controller: _policyController,
                  onChange: (newCount) async {
                    await _policyController.setValue(newCount);
                  },
                ),
              ),
              StepperButton.filled(
                icon: Icons.add,
                enabled: widget.enabled && _policyController.canIncrement,
                onTap: () async {
                  await _policyController.increment();
                },
              ),
            ],
          );
        },
      ),
    );
  }
}
