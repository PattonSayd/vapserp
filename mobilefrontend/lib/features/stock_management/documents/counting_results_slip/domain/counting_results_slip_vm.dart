import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/services/api/helper_models/response_wrapper.dart';
import 'package:vaps_erp/features/documents/models/counting_status.dart';
import 'package:vaps_erp/features/documents/models/document_type.dart';
import 'package:vaps_erp/features/products/domain/entities/product_short.dart';

class CountingResultsSlipHeaderDetailsVm {
  final String id;
  final num documentNumber;
  final String countingDate;
  final NameRefDto warehouse;
  final DocumentType documentType;
  final String? description;
  final List<CountingResultsSlipLineDetailsVm> details;
  final Auditable auditable;

  const CountingResultsSlipHeaderDetailsVm({
    required this.id,
    required this.documentNumber,
    required this.countingDate,
    required this.warehouse,
    required this.documentType,
    this.description,
    required this.details,
    required this.auditable,
  });
}

class CountingResultsSlipLineDetailsVm {
  final String id;
  final ProductShort product;
  final NameRefDto stockUnit;
  final int lineNumber;
  final num quantity;
  final String? lineDescription;
  final CountingStatus status;

  const CountingResultsSlipLineDetailsVm({
    required this.id,
    required this.lineNumber,
    required this.product,
    required this.quantity,
    required this.stockUnit,
    this.lineDescription,
    required this.status,
  });
}
