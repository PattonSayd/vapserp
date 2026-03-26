import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/services/api/helper_models/response_wrapper.dart';

class FixedAssetVm {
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

  const FixedAssetVm({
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
}
