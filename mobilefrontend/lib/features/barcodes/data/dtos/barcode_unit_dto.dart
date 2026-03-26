import 'package:vaps_erp/core/services/api/helper_models/entity_converter.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';

class BarcodeUnitDto extends EntityConverter<NameRef> {
  final String unitId;
  final String unitCode;

  const BarcodeUnitDto({
    required this.unitId,
    required this.unitCode,
  });

  factory BarcodeUnitDto.fromJson(Map<String, dynamic> json) {
    return BarcodeUnitDto(
      unitId: json['unitId'] as String,
      unitCode: json['unitCode'] as String,
    );
  }

  @override
  NameRef get toEntity => NameRef(id: unitId, name: unitCode);
}
