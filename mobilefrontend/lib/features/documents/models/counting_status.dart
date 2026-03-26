import 'package:flutter/material.dart';

enum CountingStatus {
  draft(0),
  approved(1),
  cancelled(2);

  final int value;

  const CountingStatus(this.value);

  static CountingStatus fromValue(int value) {
    return CountingStatus.values.firstWhere(
      (e) => e.value == value,
      orElse: () => CountingStatus.draft,
    );
  }

  String localize(BuildContext context) {
    return switch (this) {
      CountingStatus.draft => 'Draft',
      CountingStatus.approved => 'Approved',
      CountingStatus.cancelled => 'Cancelled',
    };
  }
}
