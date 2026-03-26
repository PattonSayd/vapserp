import 'package:vaps_erp/core/services/api/helper_models/entity_converter.dart';
import 'package:vaps_erp/features/taxes/domain/tax.dart';

class TaxDto extends EntityConverter<TaxBo> {
  final String id;
  final String name;
  final num? taxValue;
  final int? taxType;

  const TaxDto({
    required this.id,
    required this.name,
    required this.taxValue,
    required this.taxType,
  });

  @override
  TaxBo get toEntity {
    return TaxBo(
      id: id,
      name: name,
      taxValue: taxValue,
      taxType: taxType != null ? TaxType.fromIndex(taxType!) : null,
    );
  }

  factory TaxDto.fromJson(Map<String, dynamic> json) {
    return TaxDto(
      id: json['id'] as String,
      name: json['name'] as String,
      taxValue: (json['taxValue'] as num?),
      taxType: json['taxType'] as int?,
    );
  }
}
