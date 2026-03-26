import 'package:flutter/material.dart';
import 'package:vaps_erp/core/utils/validation/value_validator.dart';
import 'package:vaps_erp/generated/l10n.dart';

class EmailValidator implements FieldValidator {
  final String message;
  const EmailValidator({this.message = 'Invalid email'});

  @override
  String? validate(String? value) {
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w]{2,4}$');
    return (value != null && emailRegex.hasMatch(value)) ? null : message;
  }

  factory EmailValidator.localized(BuildContext context) {
    return EmailValidator(message: S.of(context).emailInvalid);
  }
}
