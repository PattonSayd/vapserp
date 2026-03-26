import 'package:vaps_erp/core/services/api/helper_models/entity_converter.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/services/api/helper_models/response_wrapper.dart';
import 'package:vaps_erp/features/documents/expenses/domain/expenses_vm.dart';

class ExpensesDto extends EntityConverter<ExpensesVm> {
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

  const ExpensesDto({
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

  factory ExpensesDto.fromJson(Map<String, dynamic> json) {
    return ExpensesDto(
      id: json['id'] as String,
      code: json['code'] as String,
      name: json['name'] as String,
      taxCode: json['taxCode'] as String?,
      foreignName: json['foreignName'] as String?,
      mainGroup: json['mainGroup'] != null
          ? NameRefDto.fromJson(json['mainGroup'])
          : null,
      subGroup: json['subGroup'] != null
          ? NameRefDto.fromJson(json['subGroup'])
          : null,
      unit: json['unit'] != null ? NameRefDto.fromJson(json['unit']) : null,
      tax: json['tax'] != null ? NameRefDto.fromJson(json['tax']) : null,
      account: json['account'] != null
          ? NameRefDto.fromJson(json['account'])
          : null,
      auditable: Auditable.fromJson(json['auditable']),
    );
  }

  @override
  ExpensesVm get toEntity => ExpensesVm(
    id: id,
    code: code,
    name: name,
    taxCode: taxCode,
    foreignName: foreignName,
    mainGroup: mainGroup,
    subGroup: subGroup,
    unit: unit,
    tax: tax,
    account: account,
    auditable: auditable,
  );
}
