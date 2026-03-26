import 'package:flutter/material.dart';

enum PartyType {
  debtor(0),
  creditor(1),
  both(2),
  none(3);

  final int code;

  const PartyType(this.code);

  static PartyType fromCode(int code) => PartyType.values.firstWhere(
    (e) => e.code == code,
    orElse: () =>
        throw ArgumentError.value('Unsupported party type', code.toString()),
  );

  // Localize the enum value
  String localize(BuildContext context) {
    return switch (this) {
      PartyType.debtor => 'Debetor',
      PartyType.creditor => 'Creditor',
      PartyType.both => 'Both',
      PartyType.none => 'None',
    };
  }
}
