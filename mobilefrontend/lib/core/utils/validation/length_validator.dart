import 'package:flutter/material.dart';
import 'package:vaps_erp/core/utils/validation/value_validator.dart';
import 'package:vaps_erp/generated/l10n.dart';

class MaxLengthValidator implements FieldValidator {
  final int maxLength;
  final String message;

  const MaxLengthValidator(this.maxLength, {String? message})
    : message = message ?? 'Must be at most $maxLength characters';

  @override
  String? validate(String? value) {
    if (value != null && value.length > maxLength) {
      return message;
    }
    return null;
  }

  factory MaxLengthValidator.localized(BuildContext context, int maxLength) {
    return MaxLengthValidator(
      maxLength,
      message: S.of(context).mustBeAtMostMaxlengthCharacters(maxLength),
    );
  }
}

class MinLengthValidator implements FieldValidator {
  final int minLength;
  final String message;

  MinLengthValidator(this.minLength, {String? message})
    : message = message ?? 'Must be at least $minLength characters';

  @override
  String? validate(String? value) {
    if (value == null || value.length < minLength) {
      return message;
    }
    return null;
  }

  factory MinLengthValidator.localized(BuildContext context, int minLength) {
    return MinLengthValidator(
      minLength,
      message: S.of(context).mustBeAtLeastMinlengthCharacters(minLength),
    );
  }
}
