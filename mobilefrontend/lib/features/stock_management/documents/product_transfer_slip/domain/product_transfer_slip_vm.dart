import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/services/api/helper_models/response_wrapper.dart';
import 'package:vaps_erp/features/documents/models/document_type.dart';
import 'package:vaps_erp/features/products/domain/entities/product_short.dart';

class ProductTransferSlipListItemVm {
  final String id;
  final String documentSerial;
  final num documentNumber;
  final String? externalDocumentNumber;
  final String documentDate;
  final String? externalDocumentDate;
  final DocumentType documentType;
  final num totalAmount;
  final num totalQuantity;
  final Auditable auditable;

  const ProductTransferSlipListItemVm({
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

class ProductTransferSlipHeaderDetailsVm {
  final String id;
  final DocumentType documentType;
  final bool isReturn;
  final String documentSerial;
  final num documentNumber;
  final String? externalDocumentNumber;
  final String documentDate;
  final String? externalDocumentDate;
  final num totalAmount;
  final num totalQuantity;
  final NameRefDto warehouse;
  final List<ProductTransferSlipLineDetailsVm> details;

  const ProductTransferSlipHeaderDetailsVm({
    required this.id,
    required this.documentType,
    required this.isReturn,
    required this.documentSerial,
    required this.documentNumber,
    this.externalDocumentNumber,
    required this.documentDate,
    this.externalDocumentDate,
    required this.totalAmount,
    required this.totalQuantity,
    required this.warehouse,
    required this.details,
  });
}

class ProductTransferSlipLineDetailsVm {
  final String id;
  final int lineNumber;
  final ProductShort product;
  final num quantity;
  final NameRefDto stockUnit;
  final num unitPrice;
  final num subTotal;
  final num netAmount;
  final String? description;
  final String? batchId;
  final NameRefDto? fromWarehouse;
  final NameRefDto? toWarehouse;
  final List<NameRefDto> serialNumbers;
  final List<NameRefDto> sizes;
  final List<NameRefDto> colors;
  final NameRefDto? responsibilityCenter;
  final NameRefDto? project;

  const ProductTransferSlipLineDetailsVm({
    required this.id,
    required this.lineNumber,
    required this.product,
    required this.quantity,
    required this.stockUnit,
    required this.unitPrice,
    required this.subTotal,
    required this.netAmount,
    this.description,
    this.batchId,
    this.fromWarehouse,
    this.toWarehouse,
    required this.serialNumbers,
    required this.sizes,
    required this.colors,
    this.responsibilityCenter,
    this.project,
  });
}
