import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:vaps_erp/core/services/api/helper_models/response_wrapper.dart';

class Unit extends Equatable {
  final String id;
  final String code;
  final UnitType unitType;
  final Auditable auditable;

  const Unit({
    required this.id,
    required this.code,
    required this.unitType,
    required this.auditable,
  });

  @override
  List<Object?> get props => [id, code, unitType, auditable];
}

enum UnitType {
  quantity(0),
  weight(1),
  volume(2),
  area(3),
  length(4),
  time(5),
  energy(6);

  final int code;

  const UnitType(this.code);

  static UnitType fromCode(int code) => UnitType.values.firstWhere(
    (e) => e.code == code,
    orElse: () =>
        throw ArgumentError.value('unsupported unit code', code.toString()),
  );

  // Localize the enum value
  String localize(BuildContext context) {
    return switch (this) {
      UnitType.quantity => 'Quantity',
      UnitType.weight => 'Weight',
      UnitType.volume => 'Volume',
      UnitType.area => 'Area',
      UnitType.length => 'Length',
      UnitType.time => 'Time',
      UnitType.energy => 'Energy',
    };
  }
}
