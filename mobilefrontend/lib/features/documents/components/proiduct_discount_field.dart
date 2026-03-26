import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_library/ui_library.dart';
import 'package:vaps_erp/core/extensions/num_extension.dart';
import 'package:vaps_erp/features/documents/components/number_form_field.dart';
import 'package:vaps_erp/features/sale_management/documents/sale_waybill/presentation/sale_waybill_form_screen.dart';
import 'package:vaps_erp/features/sale_management/documents/sale_waybill/presentation/sale_waybill_main_screen.dart';
import 'package:vaps_erp/features/shared/check_circle_indocator.dart';

class DiscountTypePickerField extends ConsumerWidget {
  const DiscountTypePickerField({
    super.key,
    this.initialValue,
    required this.onChanged,
  });

  final StockDiscountType? initialValue;
  final ValueChanged<StockDiscountType?> onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ValueFormField<StockDiscountType>(
      initialValue: initialValue,
      displayValue: (value) => value.localize(context),
      onChanged: onChanged,
      validator: (value) {
        if (value == null) {
          return 'Required field';
        }
        return null;
      },
      onTap: (context, value) {
        return openBottomSelection<StockDiscountType>(
          context: context,
          isScrollControlled: true,
          routeName: 'DiscountTypePickerFieldRoute',
          builder: (context) => SheetDataContainer(
            title: 'Discount',
            itemCount: StockDiscountType.values.length,
            itemBuilder: (context, index) {
              final item = StockDiscountType.values[index];
              return ListTile(
                title: Text(item.localize(context)),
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
        labelText: 'Discount',
        suffixIcon: Icon(Icons.arrow_drop_down),
      ),
    );
  }
}

class ProductDiscountField extends StatefulWidget {
  const ProductDiscountField({
    super.key,
    required this.discountType,
    required this.discountValue,
    required this.subTotal,
    required this.onTypeChanged,
    required this.onValueChanged,
  });

  final StockDiscountType discountType;
  final num discountValue;
  final num subTotal;
  final ValueSetter<StockDiscountType> onTypeChanged;
  final ValueSetter<num> onValueChanged;

  @override
  State<ProductDiscountField> createState() => _StockDiscountState();
}

class _StockDiscountState extends State<ProductDiscountField> {
  late final ValueNotifier<StockDiscountType> _discountType;
  late final TextEditingController _discountValue;

  @override
  void initState() {
    _discountType = ValueNotifier<StockDiscountType>(widget.discountType);
    _discountValue = TextEditingController(
      text: widget.discountValue.toFixedOrInt(),
    );
    super.initState();

    _discountType.addListener(() {
      _onTypeCanged();
      widget.onTypeChanged(_discountType.value);
      widget.onValueChanged(num.parse(_discountValue.text));
    });
  }

  void _onTypeCanged() {
    final type = _discountType.value;
    if (type == StockDiscountType.gift) {
      _discountValue.text = subTotal.toFixedOrInt();
    } else {
      _discountValue.text = '0';
    }
  }

  num get subTotal => widget.subTotal;

  @override
  void didUpdateWidget(covariant ProductDiscountField oldWidget) {
    if (subTotal != oldWidget.subTotal) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _onTypeCanged();
        widget.onTypeChanged(_discountType.value);
        widget.onValueChanged(num.parse(_discountValue.text));
      });
    }

    super.didUpdateWidget(oldWidget);
  }

  @override
  void dispose() {
    _discountType.removeListener(_onTypeCanged);
    _discountType.dispose();
    _discountValue.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: _discountType,
      builder: (context, type, child) {
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Flexible(
              flex: 2,
              child: DiscountTypePickerField(
                initialValue: type,
                onChanged: (type) => _discountType.value = type!,
              ),
            ),
            Expanded(
              flex: 3,
              child: Padding(
                padding: const EdgeInsets.only(left: 10),
                child: switch (type) {
                  StockDiscountType.amount => _amountType(),
                  StockDiscountType.percent => _precentType(),
                  StockDiscountType.gift => _giftType(),
                },
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _amountType() {
    return NumberFormField(
      controller: _discountValue,
      decoration: const InputDecoration(labelText: 'Amount value'),
      maxValue: subTotal.toDouble(),
      onChanged: (value) {
        widget.onValueChanged(value);
      },
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return null;
        }

        final number = double.tryParse(value) ?? 0;

        if (number > subTotal) {
          return 'Max amount can be $subTotal';
        }
        return null;
      },
    );
  }

  Widget _precentType() {
    return NumberFormField(
      controller: _discountValue,
      onChanged: (value) {
        widget.onValueChanged(value);
      },
      decoration: const InputDecoration(labelText: 'Percent value'),
      maxValue: 100,
      validator: (value) {
        final number = num.tryParse(value ?? '');
        if (number != null && number > 100) {
          return 'Max percentage can be 100';
        }
        return null;
      },
    );
  }

  Widget _giftType() {
    return NumberFormField(
      controller: _discountValue,
      readOnly: true,
      maxValue: subTotal.toDouble(),
      decoration: const InputDecoration(labelText: 'Gift value'),
    );
  }
}
