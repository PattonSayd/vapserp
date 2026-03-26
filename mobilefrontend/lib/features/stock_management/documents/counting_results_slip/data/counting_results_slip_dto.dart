import 'package:vaps_erp/core/services/api/helper_models/entity_converter.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/services/api/helper_models/response_wrapper.dart';
import 'package:vaps_erp/features/documents/models/counting_status.dart';
import 'package:vaps_erp/features/documents/models/document_type.dart';
import 'package:vaps_erp/features/products/data/dto/product_short_dto.dart';
import 'package:vaps_erp/features/stock_management/documents/counting_results_slip/domain/counting_results_slip_vm.dart';

class CountingResultsSlipHeaderDetailsDto
    extends EntityConverter<CountingResultsSlipHeaderDetailsVm> {
  final String id;
  final num documentNumber;
  final String countingDate;
  final NameRefDto warehouse;
  final int documentType;
  final String? description;
  final List<CountingResultsSlipDetailsDto> details;
  final Auditable? auditable;

  const CountingResultsSlipHeaderDetailsDto({
    required this.id,
    required this.documentNumber,
    required this.countingDate,
    required this.warehouse,
    required this.documentType,
    this.description,
    required this.details,
    this.auditable,
  });

  factory CountingResultsSlipHeaderDetailsDto.fromJson(
    Map<String, dynamic> json,
  ) {
    return CountingResultsSlipHeaderDetailsDto(
      id: json['id'] as String,
      documentNumber: json['documentNumber'] as num,
      countingDate: json['countingDate'] as String,
      warehouse: NameRefDto.fromJson(
        json['warehouse'] as Map<String, dynamic>,
      ),
      documentType: json['documentType'] as int,
      description: json['description'] as String?,
      details: (json['details'] as List<dynamic>)
          .map(
            (e) => CountingResultsSlipDetailsDto.fromJson(
              e as Map<String, dynamic>,
            ),
          )
          .toList(),
      auditable: json['auditable'] != null
          ? Auditable.fromJson(json['auditable'] as Map<String, dynamic>)
          : null,
    );
  }

  @override
  CountingResultsSlipHeaderDetailsVm get toEntity {
    return CountingResultsSlipHeaderDetailsVm(
      id: id,
      documentNumber: documentNumber,
      countingDate: countingDate,
      warehouse: warehouse,
      documentType: DocumentType.fromValue(documentType),
      description: description,
      details: details.map((e) => e.toEntity).toList(),
      auditable: auditable!,
    );
  }
}

class CountingResultsSlipDetailsDto
    extends EntityConverter<CountingResultsSlipLineDetailsVm> {
  final String id;
  final ProductShortDto product;
  final NameRefDto stockUnit;
  final int lineNumber;
  final num quantity;
  final String? lineDescription;
  final int status;

  const CountingResultsSlipDetailsDto({
    required this.id,
    required this.lineNumber,
    required this.product,
    required this.quantity,
    required this.stockUnit,
    this.lineDescription,
    required this.status,
  });

  @override
  CountingResultsSlipLineDetailsVm get toEntity {
    return CountingResultsSlipLineDetailsVm(
      id: id,
      lineNumber: lineNumber,
      product: product.toEntity,
      quantity: quantity,
      stockUnit: stockUnit,
      lineDescription: lineDescription,
      status: CountingStatus.fromValue(status),
    );
  }

  factory CountingResultsSlipDetailsDto.fromJson(
    Map<String, dynamic> json,
  ) {
    return CountingResultsSlipDetailsDto(
      id: json['id'] as String,
      lineNumber: json['lineNumber'] as int,
      product: ProductShortDto.fromJson(
        json['product'] as Map<String, dynamic>,
      ),
      quantity: json['quantity'] as num,
      stockUnit: NameRefDto.fromJson(
        json['stockUnit'] as Map<String, dynamic>,
      ),
      lineDescription: json['lineDescription'] as String?,
      status: json['status'] as int,
    );
  }
}
