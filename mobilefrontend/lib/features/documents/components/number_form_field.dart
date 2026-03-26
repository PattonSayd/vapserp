import 'package:flutter/material.dart';

import 'package:vaps_erp/features/sale_management/documents/sale_waybill/presentation/sale_waybill_form_screen.dart';

class NumberFormField extends StatelessWidget {
  const NumberFormField({
    super.key,
    this.initialValue,
    this.textAlign = TextAlign.left,
    this.onChanged,
    this.decoration,
    this.useClearAction = false,
    this.allowDecimal = true,
    this.maxValue,
    this.controller,
    this.readOnly = false,
    this.validator,
  });

  final TextAlign textAlign;
  final TextEditingController? controller;
  final num? initialValue;
  final InputDecoration? decoration;
  final bool useClearAction;
  final ValueChanged<num>? onChanged;
  final double? maxValue;
  final bool allowDecimal;
  final bool readOnly;
  final FormFieldValidator<String>? validator;

  Future<void> _onTextChanged(String value) async {
    final text = value.trim();
    if (text == '.' || text.endsWith('.')) return;
    final newCount = num.tryParse(text) ?? 0;
    onChanged?.call(newCount);
  }

  @override
  Widget build(BuildContext context) {
    return DecimalTextField(
      initialValue: initialValue?.toString(),
      textAlign: textAlign,
      allowDecimal: allowDecimal,
      maxValue: maxValue,
      useClearAction: useClearAction,
      controller: controller,
      decoration: decoration,
      readOnly: readOnly,
      enabled: !readOnly,
      validator: validator,
      onChanged: _onTextChanged,
    );
  }
}
