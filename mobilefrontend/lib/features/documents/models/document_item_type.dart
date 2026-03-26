import 'package:flutter/material.dart';

enum DocumentItemType {
  stock(0),
  service(1),
  expense(2),
  fixedAsset(3);

  final int value;

  const DocumentItemType(this.value);

  static DocumentItemType fromValue(int value) {
    return DocumentItemType.values.firstWhere(
      (e) => e.value == value,
      orElse: () => DocumentItemType.stock,
    );
  }

  String localize(BuildContext context) {
    return switch (this) {
      DocumentItemType.stock => 'Stock',
      DocumentItemType.service => 'Service',
      DocumentItemType.expense => 'Expense',
      DocumentItemType.fixedAsset => 'Fixed Asset',
    };
  }
}
