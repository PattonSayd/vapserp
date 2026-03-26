import 'package:vaps_erp/core/services/api/helper_models/entity_converter.dart';
import 'package:vaps_erp/core/services/api/helper_models/response_wrapper.dart';
import 'package:vaps_erp/features/prices/domain/price_type.dart';

class PriceTypeDto extends EntityConverter<PriceType> {
  final String id;
  final String name;
  final String? expirationDate;
  final bool includeTax;
  final String calculationType;
  final String? priceTypeExpression;
  final Auditable auditable;

  const PriceTypeDto({
    required this.id,
    required this.name,
    this.expirationDate,
    required this.includeTax,
    required this.calculationType,
    this.priceTypeExpression,
    required this.auditable,
  });

  factory PriceTypeDto.fromJson(Map<String, dynamic> json) {
    return PriceTypeDto(
      id: json['id'] as String,
      name: json['name'] as String,
      expirationDate: json['expirationDate'] as String?,
      includeTax: json['includeTax'] as bool? ?? false,
      calculationType: json['calculationType'] as String,
      priceTypeExpression: json['priceTypeExpression'] as String?,
      auditable: Auditable.fromJson(json['auditable'] as Map<String, dynamic>),
    );
  }

  @override
  PriceType get toEntity => PriceType(
    id: id,
    name: name,
    expirationDate: expirationDate != null
        ? DateTime.tryParse(expirationDate!)
        : null,
    includeTax: includeTax,
    calculationType: PriceCalculationType.fromCode(calculationType),
    priceTypeExpression: priceTypeExpression,
    auditable: auditable,
  );
}
