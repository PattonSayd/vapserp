import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:vaps_erp/core/services/api/helper_models/response_wrapper.dart';

class PriceType extends Equatable {
  final String id;
  final String name;
  final DateTime? expirationDate;
  final bool includeTax;
  final PriceCalculationType calculationType;
  final String? priceTypeExpression;
  final Auditable auditable;

  const PriceType({
    required this.id,
    required this.name,
    this.expirationDate,
    required this.includeTax,
    required this.calculationType,
    this.priceTypeExpression,
    required this.auditable,
  });

  @override
  List<Object?> get props => [
    id,
    name,
    expirationDate,
    includeTax,
    calculationType,
    priceTypeExpression,
    auditable,
  ];
}

enum PriceCalculationType {
  manual('MANUAL'),
  formula('FORMULA');

  final String code;

  const PriceCalculationType(this.code);

  static PriceCalculationType fromCode(String code) =>
      PriceCalculationType.values.firstWhere(
        (e) => e.code == code,
        orElse: () =>
            throw ArgumentError.value('unsupported unit code', code.toString()),
      );

  // Localize the enum value
  String localize(BuildContext context) {
    return switch (this) {
      PriceCalculationType.manual => 'Manual',
      PriceCalculationType.formula => 'Formula',
    };
  }
}
