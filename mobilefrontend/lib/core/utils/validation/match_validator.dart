import 'package:flutter/material.dart';
import 'package:vaps_erp/core/utils/validation/value_validator.dart';

class MatchValidator implements FieldValidator {
  final ValueGetter<String> valueToMatch;
  final String message;

  const MatchValidator({
    required this.valueToMatch,
    this.message = 'Values do not match',
  });

  @override
  String? validate(String? value) {
    final match = valueToMatch();
    if (value != match) {
      return message;
    }
    return null;
  }
}
