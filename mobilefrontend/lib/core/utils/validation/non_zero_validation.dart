import 'package:flutter/material.dart';
import 'package:vaps_erp/core/utils/validation/value_validator.dart';

class NonZeroValidator implements FieldValidator {
  final String message;

  const NonZeroValidator({this.message = 'Value cannot be 0 or start with 0'});

  @override
  String? validate(String? value) {
    if (value == null || value.trim().isEmpty) {
      return null;
    }

    final trimmed = value.trim();

    if (trimmed.startsWith('0') && !trimmed.startsWith('0.')) {
      return message;
    }

    final numValue = num.tryParse(trimmed);
    if (numValue == null) return message;
    if (numValue == 0) return message;

    return null;
  }

  factory NonZeroValidator.localized(BuildContext context) {
    return const NonZeroValidator(
      message: 'Value cannot be zero or start with zero',
    );
  }
}
