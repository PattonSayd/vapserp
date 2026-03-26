import 'package:flutter/material.dart';

enum BusinessType {
  buySell(0),
  sellOnly(1),
  buyOnly(2),
  monetary(3),
  none(4);

  final int code;

  const BusinessType(this.code);

  static BusinessType fromCode(int code) => BusinessType.values.firstWhere(
    (e) => e.code == code,
    orElse: () =>
        throw ArgumentError.value('Unsupported party type', code.toString()),
  );

  // Localize the enum value
  String localize(BuildContext context) {
    return switch (this) {
      BusinessType.buySell => 'Buy Sell',
      BusinessType.sellOnly => 'Sell Only',
      BusinessType.buyOnly => 'Buy Only',
      BusinessType.monetary => 'Monetary',
      BusinessType.none => 'None',
    };
  }
}
