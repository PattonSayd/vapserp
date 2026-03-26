import 'package:flutter/material.dart';
import 'package:vaps_erp/core/utils/validation/value_validator.dart';

class IntegerOnlyValidator implements FieldValidator {
  final String message;

  const IntegerOnlyValidator({this.message = 'Only whole numbers allowed'});

  @override
  String? validate(String? value) {
    if (value == null || value.trim().isEmpty) return null;

    final trimmed = value.trim();

    final intValue = int.tryParse(trimmed);
    if (intValue == null) {
      return message;
    }

    return null;
  }

  factory IntegerOnlyValidator.localized(BuildContext context) {
    return const IntegerOnlyValidator(message: 'Only whole numbers allowed');
  }
}
