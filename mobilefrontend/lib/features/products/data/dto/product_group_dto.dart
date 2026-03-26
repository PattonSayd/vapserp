import 'package:vaps_erp/core/services/api/helper_models/entity_converter.dart';
import 'package:vaps_erp/features/products/domain/entities/product_group.dart';

class ProductGroupDto extends EntityConverter<ProductGroup> {
  final String id;
  final String name;

  const ProductGroupDto({
    required this.id,
    required this.name,
  });

  factory ProductGroupDto.fromJson(Map<String, dynamic> json) {
    return ProductGroupDto(
      id: json['id'] as String,
      name: json['name'] as String,
    );
  }

  @override
  ProductGroup get toEntity => ProductGroup(id: id, name: name);

  @override
  String toString() => 'ProductDto(id: $id, name: $name)';
}
