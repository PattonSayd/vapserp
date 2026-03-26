import 'package:equatable/equatable.dart';
import 'package:vaps_erp/core/services/api/helper_models/response_wrapper.dart';

class ProductUnitCard with EquatableMixin {
  final String id;
  final String stockId;
  final String unitId;
  final String unitCode;
  final double? capacity;
  final bool mainUnit;
  final double? grossWeight;
  final double? netWeight;
  final double? coefficient;
  final int? unitNo;
  final num unitPrice;
  final num unitBalance;
  final double unitCost;
  final double unitMaxLevel;
  final double unitMinLevel;
  final Auditable? auditable;

  const ProductUnitCard({
    required this.id,
    required this.stockId,
    required this.unitId,
    required this.unitCode,
    this.capacity,
    required this.mainUnit,
    this.grossWeight,
    this.netWeight,
    this.coefficient,
    this.unitNo,
    required this.unitPrice,
    required this.unitBalance,
    required this.unitCost,
    required this.unitMaxLevel,
    required this.unitMinLevel,
    this.auditable,
  });

  ProductUnitCard copyWith({
    String? id,
    String? stockId,
    String? unitId,
    String? unitCode,
    double? capacity,
    bool? mainUnit,
    double? grossWeight,
    double? netWeight,
    double? coefficient,
    Auditable? auditable,
    int? unitNo,
    double? unitPrice,
    double? unitBalance,
    double? unitCost,
    double? unitMaxLevel,
    double? unitMinLevel,
  }) {
    return ProductUnitCard(
      id: id ?? this.id,
      stockId: stockId ?? this.stockId,
      unitId: unitId ?? this.unitId,
      unitCode: unitCode ?? this.unitCode,
      capacity: capacity ?? this.capacity,
      mainUnit: mainUnit ?? this.mainUnit,
      grossWeight: grossWeight ?? this.grossWeight,
      netWeight: netWeight ?? this.netWeight,
      coefficient: coefficient ?? this.coefficient,
      auditable: auditable ?? this.auditable,
      unitNo: unitNo ?? this.unitNo,
      unitPrice: unitPrice ?? this.unitPrice,
      unitBalance: unitBalance ?? this.unitBalance,
      unitCost: unitCost ?? this.unitCost,
      unitMaxLevel: unitMaxLevel ?? this.unitMaxLevel,
      unitMinLevel: unitMinLevel ?? this.unitMinLevel,
    );
  }

  @override
  List<Object?> get props => [
    id,
    stockId,
    unitId,
    unitCode,
    capacity,
    mainUnit,
    grossWeight,
    netWeight,
    coefficient,
    unitNo,
    unitPrice,
    unitBalance,
    unitCost,
    unitMaxLevel,
    unitMinLevel,
    auditable,
  ];
}
