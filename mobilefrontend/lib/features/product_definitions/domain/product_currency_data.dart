import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/features/currencies/doimain/currency.dart';

class ProductPriceData {
  final NameRef priceType;
  final NameRef unit;
  final Currency currency;
  final num price;

  const ProductPriceData({
    required this.priceType,
    required this.unit,
    required this.currency,
    required this.price,
  });

  factory ProductPriceData.fromEntity({
    required NameRef priceType,
    required NameRef unit,
    required Currency currency,
    required String price,
  }) {
    final parsedPrice = num.tryParse(price.replaceAll(',', ''));
    if (parsedPrice == null) {
      throw FormatException('Invalid price format: $price');
    }
    return ProductPriceData(
      priceType: priceType,
      unit: unit,
      currency: currency,
      price: parsedPrice,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'priceTypeId': priceType.id,
      'unitId': unit.id,
      'currencyId': currency.id,
      'price': price,
    };
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    // не проверяем price,
    // т.к. он не проверяется на уникальность
    return other is ProductPriceData &&
        other.priceType == priceType &&
        other.unit == unit &&
        other.currency == currency;
  }

  @override
  int get hashCode {
    return priceType.hashCode ^
        unit.hashCode ^
        currency.hashCode ^
        price.hashCode;
  }
}
