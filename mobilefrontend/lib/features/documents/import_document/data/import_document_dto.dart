import 'package:vaps_erp/core/services/api/helper_models/entity_converter.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/services/api/helper_models/response_wrapper.dart';

import 'package:vaps_erp/features/documents/import_document/domain/import_document_vm.dart';

class ImportDocumentDto extends EntityConverter<ImportDocumentVm> {
  final String id;
  final String code;
  final String name;
  final String description;
  final NameRefDto customer;
  final NameRefDto departureCountry;
  final NameRefDto custom;
  final NameRefDto accountingGroup;
  final String expenseDistributionCriteria;
  final Auditable auditable;

  const ImportDocumentDto({
    required this.id,
    required this.code,
    required this.name,
    required this.description,
    required this.customer,
    required this.departureCountry,
    required this.custom,
    required this.accountingGroup,
    required this.expenseDistributionCriteria,
    required this.auditable,
  });

  factory ImportDocumentDto.fromJson(Map<String, dynamic> json) {
    return ImportDocumentDto(
      id: json['id'] as String,
      code: json['code'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      customer: NameRefDto.fromJson(json['customer'] as Map<String, dynamic>),
      departureCountry: NameRefDto.fromJson(
        json['departureCountry'] as Map<String, dynamic>,
      ),
      custom: NameRefDto.fromJson(json['custom'] as Map<String, dynamic>),
      accountingGroup: NameRefDto.fromJson(
        json['accountingGroup'] as Map<String, dynamic>,
      ),
      expenseDistributionCriteria:
          json['expenseDistributionCriteria'] as String,
      auditable: Auditable.fromJson(json['auditable'] as Map<String, dynamic>),
    );
  }

  @override
  ImportDocumentVm get toEntity => ImportDocumentVm(
    id: id,
    code: code,
    name: name,
    description: description,
    customer: customer,
    departureCountry: departureCountry,
    custom: custom,
    accountingGroup: accountingGroup,
    expenseDistributionCriteria: expenseDistributionCriteria,
    auditable: auditable,
  );
}
