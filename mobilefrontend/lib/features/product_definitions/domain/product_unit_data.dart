import 'package:equatable/equatable.dart';

import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';

@Deprecated('Use ProductUnit[ProductUnitDto]')
class ProductUnitData extends Equatable {
  final NameRef? unit;
  final double? capacity;
  final bool mainUnit;
  final double? grossWeight;
  final double? netWeight;
  final double? coefficient;
  final String unitCode;

  const ProductUnitData({
    this.unit,
    this.capacity,
    required this.mainUnit,
    this.grossWeight,
    this.netWeight,
    this.coefficient,
    required this.unitCode,
  });

  Map<String, dynamic> toJson() {
    return {
      'unitId': unit!.id,
      if (capacity != null) 'capacity': capacity,
      'mainUnit': mainUnit,
      if (grossWeight != null) 'grossWeight': grossWeight,
      if (netWeight != null) 'netWeight': netWeight,
      if (coefficient != null) 'coefficient': coefficient,
      'unitCode': unitCode,
    };
  }

  @override
  List<Object?> get props => [
    unit,
    capacity,
    mainUnit,
    grossWeight,
    netWeight,
    coefficient,
    unitCode,
  ];

  ProductUnitData copyWith({
    NameRef? unit,
    double? capacity,
    bool? mainUnit,
    double? grossWeight,
    double? netWeight,
    double? coefficient,
    String? unitCode,
  }) {
    return ProductUnitData(
      unit: unit ?? this.unit,
      capacity: capacity ?? this.capacity,
      mainUnit: mainUnit ?? this.mainUnit,
      grossWeight: grossWeight ?? this.grossWeight,
      netWeight: netWeight ?? this.netWeight,
      coefficient: coefficient ?? this.coefficient,
      unitCode: unitCode ?? this.unitCode,
    );
  }
}
