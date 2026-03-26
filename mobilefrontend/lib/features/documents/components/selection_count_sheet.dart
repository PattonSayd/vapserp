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

class _SelectionCountController extends ValueNotifier<List<CountByItem>> {
  _SelectionCountController(super.value);

  num countOf(String id) {
    final i = value.indexWhere((e) => e.id == id);
    return i >= 0 ? value[i].count : 0;
  }

  void increment(String id, String name, num count) {
    final List<CountByItem> mutableItems = List.from(value);
    final index = mutableItems.indexWhere((c) => c.id == id);

    if (index >= 0) {
      mutableItems[index] = mutableItems[index].copyWith(
        count: count,
      );
    } else {
      if (count <= 0) return;
      mutableItems.add(
        CountByItem(
          id: id,
          count: count,
          name: name,
        ),
      );
    }

    value = mutableItems;
  }

  void decrement(String id, num count) {
    final List<CountByItem> mutableItems = List.from(value);
    final index = mutableItems.indexWhere((c) => c.id == id);

    if (index >= 0) {
      if (count > 1) {
        mutableItems[index] = mutableItems[index].copyWith(
          count: count,
        );
      } else {
        mutableItems.removeAt(index);
      }
    }

    value = mutableItems;
  }

  void setCount({
    required String id,
    required String name,
    required num count,
  }) {
    final List<CountByItem> mutableItems = List.from(value);
    final index = mutableItems.indexWhere((c) => c.id == id);

    if (count <= 0) {
      if (index >= 0) mutableItems.removeAt(index);
      value = mutableItems;
      return;
    }

    if (index >= 0) {
      mutableItems[index] = mutableItems[index].copyWith(count: count);
    } else {
      mutableItems.add(CountByItem(id: id, name: name, count: count));
    }

    value = mutableItems;
  }
}

class SelectionCountSheet extends StatefulWidget {
  const SelectionCountSheet({
    super.key,
    this.initialValue,
    required this.title,
    required this.data,
    required this.policy,
  });

  final List<CountPerWarehouse> data;
  final List<CountByItem>? initialValue;
  final String title;
  final WarehousePolicy policy;

  @override
  State<SelectionCountSheet> createState() => _SelectionCountSheetState();
}

class _SelectionCountSheetState extends State<SelectionCountSheet> {
  late final _SelectionCountController _state;

  @override
  void initState() {
    super.initState();
    _state = _SelectionCountController(
      widget.initialValue ?? const <CountByItem>[],
    );
  }

  @override
  void dispose() {
    _state.dispose();
    super.dispose();
  }

  void _onIncrement(CountPerWarehouse item, num count) {
    _state.increment(item.id, item.name, count);
  }

  void _onDecrement(CountPerWarehouse item, num count) {
    _state.decrement(item.id, count);
  }

  void _onTextChange(CountPerWarehouse item, num newCount) {
    _state.setCount(
      id: item.id,
      name: item.name,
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
                      return _SelectionCountRow(
                        key: ValueKey(item.id),
                        item: item,
                        policy: widget.policy,
                        initialCount: _state.countOf(item.id),
                        onIncrement: (count) => _onIncrement(item, count),
                        onDecrement: (count) => _onDecrement(item, count),
                        onTextChange: (count) => _onTextChange(item, count),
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

class _SelectionCountRow extends StatefulWidget {
  const _SelectionCountRow({
    super.key,
    required this.item,
    required this.policy,
    required this.initialCount,
    required this.onIncrement,
    required this.onDecrement,
    required this.onTextChange,
  });

  final CountPerWarehouse item;
  final WarehousePolicy policy;
  final num initialCount;
  final ValueChanged<num> onIncrement;
  final ValueChanged<num> onDecrement;
  final ValueChanged<num> onTextChange;

  @override
  State<_SelectionCountRow> createState() => _SelectionCountRowState();
}

class _SelectionCountRowState extends State<_SelectionCountRow> {
  late final QuantityPolicyController _policyController;

  @override
  void initState() {
    super.initState();
    _policyController = QuantityPolicyController(
      initialCount: widget.initialCount,
      balance: widget.item.balance,
      policy: widget.policy,
      onShowWarning: _showPolicyDialog,
    );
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

  Future<void> _onIncrement() async {
    await _policyController.increment();
    widget.onIncrement(_policyController.count);
  }

  void _onDecrement() {
    _policyController.decrement();
    widget.onDecrement(_policyController.count);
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
                    '${widget.item.name} - $text',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodyLarge,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              StepperButton.filled(
                icon: Icons.remove,
                enabled: _policyController.canDecrement,
                onTap: _onDecrement,
              ),
              SizedBox(
                width: 70,
                height: 36,
                child: QuantityCountField.compact(
                  controller: _policyController,
                  onChange: (newCount) async {
                    await _policyController.setValue(newCount);
                    widget.onTextChange(_policyController.count);
                  },
                ),
              ),
              StepperButton.filled(
                icon: Icons.add,
                enabled: _policyController.canIncrement,
                onTap: _onIncrement,
              ),
            ],
          );
        },
      ),
    );
  }
}
