import 'package:vaps_erp/core/extensions/num_extension.dart';
import 'package:vaps_erp/core/services/api/helper_models/entity_converter.dart';
import 'package:vaps_erp/features/products/domain/entities/product_unit_card.dart';

class ProductUnitCardDto extends EntityConverter<ProductUnitCard> {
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
  final double unitPrice;
  final double unitBalance;
  final double unitCost;
  final double unitMaxLevel;
  final double unitMinLevel;

  const ProductUnitCardDto({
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
  });

  factory ProductUnitCardDto.fromJson(Map<String, dynamic> json) {
    return ProductUnitCardDto(
      id: json['id'] as String,
      stockId: json['stockId'] as String,
      unitId: json['unitId'] as String,
      unitCode: json['unitCode'] as String,
      capacity: (json['capacity'] as num?)?.toDouble(),
      mainUnit: json['mainUnit'] as bool,
      grossWeight: (json['grossWeight'] as num?)?.toDouble(),
      netWeight: (json['netWeight'] as num?)?.toDouble(),
      coefficient: (json['coefficient'] as num?)?.toDouble(),
      unitNo: (json['unitNo'] as num?)?.toInt(),
      unitPrice: (json['unitPrice'] as num).toDouble(),
      unitBalance: (json['unitBalance'] as num).toDouble(),
      unitCost: (json['unitCost'] as num).toDouble(),
      unitMaxLevel: (json['unitMaxLevel'] as num).toDouble(),
      unitMinLevel: (json['unitMinLevel'] as num).toDouble(),
    );
  }

  @override
  ProductUnitCard get toEntity => ProductUnitCard(
    id: id,
    stockId: stockId,
    unitId: unitId,
    unitCode: unitCode,
    capacity: capacity,
    mainUnit: mainUnit,
    grossWeight: grossWeight,
    netWeight: netWeight,
    coefficient: coefficient,
    unitNo: unitNo,
    unitPrice: unitPrice,
    unitBalance: unitBalance.doubleOrInt(),
    unitCost: unitCost,
    unitMaxLevel: unitMaxLevel,
    unitMinLevel: unitMinLevel,
  );
}
