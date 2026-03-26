import 'package:vaps_erp/core/services/api/helper_models/entity_converter.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/services/api/helper_models/response_wrapper.dart';
import 'package:vaps_erp/features/documents/service_item/domain/service_item_vm.dart';

class ServiceItemDto extends EntityConverter<ServiceItemVm> {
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

  const ServiceItemDto({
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

  factory ServiceItemDto.fromJson(
    Map<String, dynamic> json,
  ) => ServiceItemDto(
    id: json['id'] as String,
    name: json['name'] as String,
    foreignName: json['foreignName'] as String,
    taxCode: json['taxCode'] as String,
    isDisabled: json['isDisabled'] as bool,
    tax: NameRefDto.fromJson(json['tax'] as Map<String, dynamic>),
    mainGroup: NameRefDto.fromJson(json['mainGroup'] as Map<String, dynamic>),
    subGroup: json['subGroup'] != null
        ? NameRefDto.fromJson(json['subGroup'] as Map<String, dynamic>)
        : null,
    unit: NameRefDto.fromJson(json['unit'] as Map<String, dynamic>),
    accounting: NameRefDto.fromJson(json['accounting'] as Map<String, dynamic>),
    auditable: Auditable.fromJson(json['auditable'] as Map<String, dynamic>),
  );

  @override
  ServiceItemVm get toEntity {
    return ServiceItemVm(
      id: id,
      name: name,
      foreignName: foreignName,
      taxCode: taxCode,
      isDisabled: isDisabled,
      tax: tax,
      mainGroup: mainGroup,
      subGroup: subGroup,
      unit: unit,
      accounting: accounting,
      auditable: auditable,
    );
  }
}
