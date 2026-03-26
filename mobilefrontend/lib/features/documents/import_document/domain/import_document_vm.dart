import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/services/api/helper_models/response_wrapper.dart';

class ImportDocumentVm {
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

  const ImportDocumentVm({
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
}
