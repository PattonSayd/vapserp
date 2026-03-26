import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/services/api/helper_models/response_wrapper.dart';
import 'package:vaps_erp/features/products/domain/entities/product_short.dart';

class InterWarehouseOrderListItemVm {
  final String id;
  final String documentSerial;
  final num documentNumber;
  final String? externalDocumentNumber;
  final String documentDate;
  final String? externalDocumentDate;
  final num totalAmount;
  final num totalQuantity;
  final NameRefDto fromWarehouse;
  final NameRefDto toWarehouse;
  final Auditable auditable;

  const InterWarehouseOrderListItemVm({
    required this.id,
    required this.documentSerial,
    required this.documentNumber,
    this.externalDocumentNumber,
    required this.documentDate,
    this.externalDocumentDate,
    required this.totalAmount,
    required this.totalQuantity,
    required this.fromWarehouse,
    required this.toWarehouse,
    required this.auditable,
  });
}

class InterWarehouseOrderHeaderDetailsVm {
  final String id;
  final String documentSerial;
  final num documentNumber;
  final String? externalDocumentNumber;
  final String documentDate;
  final String? externalDocumentDate;
  final NameRefDto fromWarehouse;
  final NameRefDto toWarehouse;
  final List<InterWarehouseOrderLineDetailsVm> details;

  const InterWarehouseOrderHeaderDetailsVm({
    required this.id,
    required this.documentSerial,
    required this.documentNumber,
    this.externalDocumentNumber,
    required this.documentDate,
    this.externalDocumentDate,
    required this.fromWarehouse,
    required this.toWarehouse,
    required this.details,
  });
}

class InterWarehouseOrderLineDetailsVm {
  final String id;
  final int lineNumber;
  final ProductShort product;
  final num quantity;
  final NameRefDto stockUnit;
  final num unitPrice;
  final num netAmount;
  final num deliveredQuantity;
  final String? description;
  final NameRefDto? purchaseRequest;
  final bool isClosed;
  final NameRefDto? responsibilityCenter;
  final NameRefDto? closingReason;
  final NameRefDto? project;
  final List<NameRefDto> sizes;
  final List<NameRefDto> colors;

  const InterWarehouseOrderLineDetailsVm({
    required this.id,
    required this.lineNumber,
    required this.product,
    required this.quantity,
    required this.stockUnit,
    required this.unitPrice,
    required this.netAmount,
    required this.deliveredQuantity,
    this.description,
    this.purchaseRequest,
    required this.isClosed,
    this.closingReason,
    this.project,
    this.responsibilityCenter,
    required this.sizes,
    required this.colors,
  });
}
