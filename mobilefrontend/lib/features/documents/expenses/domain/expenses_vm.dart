import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/services/api/helper_models/response_wrapper.dart';

class ExpensesVm {
  final String id;
  final String code;
  final String name;
  final String? taxCode;
  final String? foreignName;
  final NameRefDto? mainGroup;
  final NameRefDto? subGroup;
  final NameRefDto? unit;
  final NameRefDto? tax;
  final NameRefDto? account;
  final Auditable auditable;

  const ExpensesVm({
    required this.id,
    required this.code,
    required this.name,
    this.taxCode,
    this.foreignName,
    this.mainGroup,
    this.subGroup,
    this.unit,
    this.tax,
    this.account,
    required this.auditable,
  });
}
