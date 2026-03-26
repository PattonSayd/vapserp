import 'package:vaps_erp/core/services/api/helper_models/entity_converter.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/services/api/helper_models/response_wrapper.dart';
import 'package:vaps_erp/features/products/domain/entities/price.dart';

class PriceDto extends EntityConverter<Price> {
  final String id;
  final NameRefDto stock;
  final NameRefDto priceType;
  final NameRefDto unit;
  final NameRefDto? currency;
  final double price;
  final Auditable auditable;

  const PriceDto({
    required this.id,
    required this.stock,
    required this.priceType,
    required this.unit,
    this.currency,
    required this.price,
    required this.auditable,
  });

  @override
  Price get toEntity => Price(
    id: id,
    stock: stock.toEntity,
    priceType: priceType.toEntity,
    unit: unit.toEntity,
    currency: currency?.toEntity,
    price: price,
    auditable: auditable,
  );

  factory PriceDto.fromJson(Map<String, dynamic> json) {
    return PriceDto(
      id: json['id'] as String,
      stock: NameRefDto.fromJson(json['stock']),
      priceType: NameRefDto.fromJson(json['priceType']),
      unit: NameRefDto.fromJson(json['unit']),
      currency: json['currency'] != null
          ? NameRefDto.fromJson(json['currency'])
          : null,
      price: (json['price'] as num).toDouble(),
      auditable: Auditable.fromJson(json['auditable']),
    );
  }
}
