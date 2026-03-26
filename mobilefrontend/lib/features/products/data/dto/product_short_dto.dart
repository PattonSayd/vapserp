import 'package:vaps_erp/core/services/api/helper_models/entity_converter.dart';
import 'package:vaps_erp/features/products/domain/entities/product_short.dart';

class ProductShortDto extends EntityConverter<ProductShort> {
  final String id;
  final String name;
  final String code;

  const ProductShortDto({
    required this.id,
    required this.name,
    required this.code,
  });

  factory ProductShortDto.fromJson(Map<String, dynamic> json) {
    return ProductShortDto(
      id: json['id'] as String,
      name: json['name'] as String,
      code: json['code'] as String,
    );
  }

  @override
  ProductShort get toEntity => ProductShort(id: id, name: name, code: code);

  @override
  String toString() => 'ProductShort(id: $id, name: $name, code: $code)';
}
