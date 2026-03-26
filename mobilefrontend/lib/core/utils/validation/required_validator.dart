import 'package:flutter/material.dart';
import 'package:vaps_erp/core/utils/validation/value_validator.dart';
import 'package:vaps_erp/generated/l10n.dart';

class RequiredValidator implements FieldValidator {
  final String message;
  const RequiredValidator({this.message = 'Field is required'});

  @override
  String? validate(String? value) {
    return (value == null || value.trim().isEmpty) ? message : null;
  }

  factory RequiredValidator.localized(BuildContext context) {
    return RequiredValidator(message: S.of(context).fieldIsRequired);
  }
}
