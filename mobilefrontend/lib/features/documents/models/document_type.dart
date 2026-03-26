import 'package:flutter/material.dart';

enum DocumentType {
  fullInventory(0),
  spotCheck(1);

  final int value;

  const DocumentType(this.value);

  static DocumentType fromValue(int value) {
    return DocumentType.values.firstWhere(
      (e) => e.value == value,
      orElse: () => DocumentType.fullInventory,
    );
  }

  String localize(BuildContext context) {
    return switch (this) {
      DocumentType.fullInventory => 'Full Inventory',
      DocumentType.spotCheck => 'Spot Check',
    };
  }
}
