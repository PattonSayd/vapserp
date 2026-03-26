import 'package:vaps_erp/core/services/api/helper_models/entity_converter.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/services/api/helper_models/response_wrapper.dart';
import 'package:vaps_erp/features/documents/fixed_asset/domain/fixed_asset_vm.dart';

class FixedAssetDto extends EntityConverter<FixedAssetVm> {
  final String id;
  final String code;
  final String name;
  final String description;
  final NameRefDto unit;
  final NameRefDto assignedDepartment;
  final NameRefDto assignedEmployee;
  final NameRefDto? mainGroup;
  final NameRefDto? subGroup;
  final double depreciationRate;
  final NameRefDto accountingGroup;
  final Auditable auditable;

  const FixedAssetDto({
    required this.id,
    required this.code,
    required this.name,
    required this.description,
    required this.unit,
    required this.assignedDepartment,
    required this.assignedEmployee,
    this.mainGroup,
    this.subGroup,
    required this.depreciationRate,
    required this.accountingGroup,
    required this.auditable,
  });

  factory FixedAssetDto.fromJson(Map<String, dynamic> json) {
    return FixedAssetDto(
      id: json['id'] as String,
      code: json['code'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      unit: NameRefDto.fromJson(json['unit'] as Map<String, dynamic>),
      assignedDepartment: NameRefDto.fromJson(
        json['assignedDepartment'] as Map<String, dynamic>,
      ),
      assignedEmployee: NameRefDto.fromJson(
        json['assignedEmployee'] as Map<String, dynamic>,
      ),
      mainGroup: json['mainGroup'] != null
          ? NameRefDto.fromJson(json['mainGroup'] as Map<String, dynamic>)
          : null,
      subGroup: json['subGroup'] != null
          ? NameRefDto.fromJson(json['subGroup'] as Map<String, dynamic>)
          : null,
      depreciationRate: (json['depreciationRate'] as num).toDouble(),
      accountingGroup: NameRefDto.fromJson(
        json['accountingGroup'] as Map<String, dynamic>,
      ),
      auditable: Auditable.fromJson(json['auditable'] as Map<String, dynamic>),
    );
  }

  @override
  FixedAssetVm get toEntity {
    return FixedAssetVm(
      id: id,
      code: code,
      name: name,
      description: description,
      unit: unit,
      assignedDepartment: assignedDepartment,
      assignedEmployee: assignedEmployee,
      mainGroup: mainGroup,
      subGroup: subGroup,
      depreciationRate: depreciationRate,
      accountingGroup: accountingGroup,
      auditable: auditable,
    );
  }
}
