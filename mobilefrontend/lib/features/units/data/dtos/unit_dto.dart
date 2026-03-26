import 'package:vaps_erp/core/services/api/helper_models/entity_converter.dart';
import 'package:vaps_erp/core/services/api/helper_models/response_wrapper.dart';
import 'package:vaps_erp/features/units/domain/unit.dart';

class UnitDto implements EntityConverter<Unit> {
  final String id;
  final String code;
  final int unitType;
  final Auditable auditable;

  const UnitDto({
    required this.id,
    required this.code,
    required this.unitType,
    required this.auditable,
  });

  @override
  Unit get toEntity => Unit(
    code: code,
    id: id,
    unitType: UnitType.fromCode(unitType),
    auditable: auditable,
  );

  factory UnitDto.fromJson(Map<String, dynamic> json) {
    return UnitDto(
      id: json['id'] as String,
      code: json['code'] as String,
      unitType: json['unitType'] as int,
      auditable: Auditable.fromJson(
        json['auditable'] as Map<String, dynamic>,
      ),
    );
  }
}
