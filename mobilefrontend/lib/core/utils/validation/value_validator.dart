import 'package:flutter/material.dart';

abstract class FieldValidator {
  String? validate(String? value);
}

/// A utility class to combine multiple field validators into a single validator.
///
/// Important: Validators run sequentially in the order they are added.
/// If an earlier validator fails, subsequent validators are skipped.
/// Therefore, place basic validations like Required first, followed by more specific validations.
class ValueValidator {
  static FormFieldValidator<String> combine(List<FieldValidator> validators) {
    return (value) {
      for (final validator in validators) {
        final result = validator.validate(value);
        if (result != null) return result;
      }
      return null;
    };
  }
}
