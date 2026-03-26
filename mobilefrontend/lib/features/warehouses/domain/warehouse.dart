import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/services/api/helper_models/response_wrapper.dart';

class Warehouse extends Equatable {
  final String id;
  final String name;
  final WarehouseType type;
  final NameRef? responsibilityCenter;
  final String? telNumber;
  final String? address;
  final String? longitude;
  final String? latitude;
  final double totalArea;
  final double totalVolume;
  final WarehousePolicy warehousePolicy;
  final Auditable auditable;

  const Warehouse({
    required this.id,
    required this.name,
    required this.type,
    required this.auditable,
    this.responsibilityCenter,
    this.telNumber,
    this.address,
    this.longitude,
    this.latitude,
    required this.totalArea,
    required this.totalVolume,
    required this.warehousePolicy,
  });

  @override
  List<Object?> get props => [
    id,
    name,
    type,
    responsibilityCenter,
    telNumber,
    address,
    longitude,
    latitude,
    totalArea,
    totalVolume,
    warehousePolicy,
    auditable,
  ];
}

enum WarehouseType {
  main(0),
  branch(1),
  transport(2);

  final int code;

  const WarehouseType(this.code);

  static WarehouseType fromCode(int code) => WarehouseType.values.firstWhere(
    (e) => e.code == code,
    orElse: () =>
        throw ArgumentError.value('unsupported unit code', code.toString()),
  );

  // Localize the enum value
  String localize(BuildContext context) {
    return switch (this) {
      WarehouseType.main => 'Main',
      WarehouseType.branch => 'Branch',
      WarehouseType.transport => 'Transport',
    };
  }
}

enum WarehousePolicy {
  continuex(0),
  warnAndContinue(1),
  warnAndStop(2),
  standart(-1),
  skip(-2);

  final int code;

  const WarehousePolicy(this.code);

  static WarehousePolicy fromCode(int code) =>
      WarehousePolicy.values.firstWhere(
        (e) => e.code == code,
        orElse: () =>
            throw ArgumentError.value('unsupported unit code', code.toString()),
      );

  // Localize the enum value
  String localize(BuildContext context) {
    return switch (this) {
      WarehousePolicy.continuex => 'Continue',
      WarehousePolicy.warnAndContinue =>
        'The entered quantity exceeds the available balance',
      WarehousePolicy.warnAndStop =>
        'The entered quantity exceeds the available balance. You cannot proceed with this quantity',
      WarehousePolicy.standart => 'Standard',
      WarehousePolicy.skip => 'Skip balance check',
    };
  }

  // Combine warehouse policy with the ability to go below zero
  WarehousePolicy policyValue(bool canBelowZero) {
    return canBelowZero ? this : WarehousePolicy.standart;
  }
}
