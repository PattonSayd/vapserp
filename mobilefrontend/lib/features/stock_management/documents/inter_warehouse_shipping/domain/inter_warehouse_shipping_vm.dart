import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/services/api/helper_models/response_wrapper.dart';
import 'package:vaps_erp/features/products/domain/entities/product_short.dart';

class InterWarehouseShippingListItemVm {
  final String id;
  final String documentSerial;
  final num documentNumber;
  final String? externalDocumentNumber;
  final String documentDate;
  final String? externalDocumentDate;
  final int documentType;
  final num totalAmount;
  final num totalQuantity;
  final NameRefDto fromWarehouse;
  final NameRefDto toWarehouse;
  final NameRefDto shippingWarehouse;
  final Auditable auditable;

  const InterWarehouseShippingListItemVm({
    required this.id,
    required this.documentSerial,
    required this.documentNumber,
    this.externalDocumentNumber,
    required this.documentDate,
    this.externalDocumentDate,
    required this.documentType,
    required this.totalAmount,
    required this.totalQuantity,
    required this.fromWarehouse,
    required this.toWarehouse,
    required this.shippingWarehouse,
    required this.auditable,
  });
}

class InterWarehouseShippingHeaderDetailsVm {
  final String id;
  final String documentSerial;
  final num documentNumber;
  final String? externalDocumentNumber;
  final String documentDate;
  final String? externalDocumentDate;
  final int documentType;
  final num totalAmount;
  final num totalQuantity;
  final NameRefDto fromWarehouse;
  final NameRefDto toWarehouse;
  final NameRefDto shippingWarehouse;
  final List<InterWarehouseShippingLineDetailsVm> details;

  const InterWarehouseShippingHeaderDetailsVm({
    required this.id,
    required this.documentSerial,
    required this.documentNumber,
    this.externalDocumentNumber,
    required this.documentDate,
    this.externalDocumentDate,
    required this.documentType,
    required this.totalAmount,
    required this.totalQuantity,
    required this.fromWarehouse,
    required this.toWarehouse,
    required this.shippingWarehouse,
    required this.details,
  });
}

class InterWarehouseShippingLineDetailsVm {
  final String id;
  final int lineNumber;
  final ProductShort product;
  final num quantity;
  final NameRefDto stockUnit;
  final num unitPrice;
  final num subTotal;
  final num netAmount;
  final NameRefDto? responsibilityCenter;
  final NameRefDto? project;
  final num? costPrice;
  final String? description;
  final String? batchId;
  final List<NameRefDto> serialNumbers;
  final List<NameRefDto> sizes;
  final List<NameRefDto> colors;
  final bool isDelivered;

  const InterWarehouseShippingLineDetailsVm({
    required this.id,
    required this.lineNumber,
    required this.product,
    required this.quantity,
    required this.stockUnit,
    required this.unitPrice,
    required this.subTotal,
    required this.netAmount,
    this.responsibilityCenter,
    this.project,
    this.costPrice,
    this.description,
    this.batchId,
    required this.serialNumbers,
    required this.sizes,
    required this.colors,
    required this.isDelivered,
  });
}
