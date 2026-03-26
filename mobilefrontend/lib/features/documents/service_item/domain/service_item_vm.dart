import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/services/api/helper_models/response_wrapper.dart';

class ServiceItemVm {
  final String id;
  final String name;
  final String foreignName;
  final String taxCode;
  final bool isDisabled;
  final NameRefDto tax;
  final NameRefDto mainGroup;
  final NameRefDto? subGroup;
  final NameRefDto unit;
  final NameRefDto accounting;
  final Auditable auditable;

  const ServiceItemVm({
    required this.id,
    required this.name,
    required this.foreignName,
    required this.taxCode,
    required this.isDisabled,
    required this.tax,
    required this.mainGroup,
    this.subGroup,
    required this.unit,
    required this.accounting,
    required this.auditable,
  });
}
