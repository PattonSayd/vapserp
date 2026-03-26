import 'package:flutter/material.dart';
import 'package:vaps_erp/core/utils/validation/value_validator.dart';
import 'package:vaps_erp/generated/l10n.dart';

class PasswordValidator implements FieldValidator {
  final String message;

  const PasswordValidator({
    this.message = 'Password must include letters and numbers',
  });

  @override
  String? validate(String? value) {
    assert(
      value != null && value.isNotEmpty,
      'PasswordValidator: expected non-null, non-empty value, adding a RequiredValidation or MinLengthValidation before this validator is recommended',
    );

    final hasLetter = RegExp(r'[A-Za-z]').hasMatch(value!);
    final hasNumber = RegExp(r'\d').hasMatch(value);
    if (!hasLetter || !hasNumber) {
      return message;
    }
    return null;
  }

  factory PasswordValidator.localized(BuildContext context) {
    return PasswordValidator(
      message: S.of(context).passwordRequirementLettersNumbers,
    );
  }
}
