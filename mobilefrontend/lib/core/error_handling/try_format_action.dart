import 'package:flutter/material.dart';
import 'package:vaps_erp/features/shared/show_pop_error.dart';

void tryFormatException<T>(BuildContext context, T Function() action) {
  try {
    action();
  } on FormatException catch (e) {
    showPopError(
      context,
      title: const Text('Invalid format'),
      message: e.message,
    );
  }
}
