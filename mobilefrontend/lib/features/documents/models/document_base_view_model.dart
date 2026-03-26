import 'package:vaps_erp/core/services/api/helper_models/entity_converter.dart';
import 'package:vaps_erp/core/services/api/helper_models/response_wrapper.dart';

class DocumentBaseViewDto extends EntityConverter<DocumentBaseViewModel> {
  final String docId;
  final String documentSerial;
  final num documentNumber;
  final String? externalDocumentNumber;
  final String documentDate;
  final String? externalDocumentDate;
  final int documentType;
  final num totalAmount;
  final num totalQuantity;
  final Auditable auditable;

  const DocumentBaseViewDto({
    required this.docId,
    required this.documentSerial,
    required this.documentNumber,
    this.externalDocumentNumber,
    required this.documentDate,
    this.externalDocumentDate,
    required this.documentType,
    required this.totalAmount,
    required this.totalQuantity,
    required this.auditable,
  });

  @override
  DocumentBaseViewModel get toEntity => DocumentBaseViewModel(
    id: docId,
    documentSerial: documentSerial,
    documentNumber: documentNumber,
    externalDocumentNumber: externalDocumentNumber,
    documentDate: documentDate,
    externalDocumentDate: externalDocumentDate,
    documentType: documentType,
    totalAmount: totalAmount,
    totalQuantity: totalQuantity,
    auditable: auditable,
  );

  factory DocumentBaseViewDto.fromJson(Map<String, dynamic> json) {
    return DocumentBaseViewDto(
      docId: json['docId'] as String,
      documentSerial: json['documentSerial'] as String,
      documentNumber: json['documentNumber'] as int,
      externalDocumentNumber: json['externalDocumentNumber'] as String?,
      documentDate: json['documentDate'] as String,
      externalDocumentDate: json['externalDocumentDate'] as String?,
      documentType: (json['documentType'] as num).toInt(),
      totalAmount: json['totalAmount'] as num,
      totalQuantity: json['totalQuantity'] as num,
      auditable: Auditable.fromJson(json['auditable'] as Map<String, dynamic>),
    );
  }
}

class DocumentBaseViewModel {
  final String id;
  final String documentSerial;
  final num documentNumber;
  final String? externalDocumentNumber;
  final String documentDate;
  final String? externalDocumentDate;
  final int documentType;
  final num totalAmount;
  final num totalQuantity;
  final Auditable auditable;

  const DocumentBaseViewModel({
    required this.id,
    required this.documentSerial,
    required this.documentNumber,
    this.externalDocumentNumber,
    required this.documentDate,
    this.externalDocumentDate,
    required this.documentType,
    required this.totalAmount,
    required this.totalQuantity,
    required this.auditable,
  });
}
