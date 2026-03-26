import 'package:flutter/material.dart';

enum ProductType {
  invoiceProduct(0),
  internalUseProduct(1),
  unstoredSemiFinishedProduct(2),
  storedSemiFinishedProduct(3),
  endProduct(4),
  byProduct(5),
  internalUserProduct(6),
  consumableProduct(7),
  sparePartProduct(8),
  fuel(9),
  dismantledItem(10),
  mainRawMaterial(11);

  final int code;

  const ProductType(this.code);

  static ProductType fromCode(int code) => ProductType.values.firstWhere(
    (e) => e.code == code,
    orElse: () => throw ArgumentError.value(
      'unsupported product type',
      code.toString(),
    ),
  );

  // Localize the enum value
  String localize(BuildContext context) {
    return switch (this) {
      ProductType.invoiceProduct => 'Invoice product',
      ProductType.internalUseProduct => 'Internal use product',
      ProductType.unstoredSemiFinishedProduct =>
        'Unstored semi-finished product',
      ProductType.storedSemiFinishedProduct => 'Stored semi-finished product',
      ProductType.endProduct => 'End product',
      ProductType.byProduct => 'By-product',
      ProductType.internalUserProduct => 'Internal user product',
      ProductType.consumableProduct => 'Consumable product',
      ProductType.sparePartProduct => 'Spare part product',
      ProductType.fuel => 'Fuel',
      ProductType.dismantledItem => 'Dismantled item',
      ProductType.mainRawMaterial => 'Main raw material',
    };
  }
}
