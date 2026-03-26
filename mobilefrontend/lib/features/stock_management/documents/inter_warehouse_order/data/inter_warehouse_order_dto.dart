import 'package:vaps_erp/core/services/api/helper_models/entity_converter.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/services/api/helper_models/response_wrapper.dart';
import 'package:vaps_erp/features/products/data/dto/product_short_dto.dart';
import 'package:vaps_erp/features/stock_management/documents/inter_warehouse_order/domain/inter_warehouse_order_vm.dart';

class InterWarehouseOrderListItemDto
    extends EntityConverter<InterWarehouseOrderListItemVm> {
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

  const InterWarehouseOrderListItemDto({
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

  factory InterWarehouseOrderListItemDto.fromJson(
    Map<String, dynamic> json,
  ) {
    return InterWarehouseOrderListItemDto(
      id: json['id'] as String,
      documentSerial: json['documentSerial'] as String,
      documentNumber: json['documentNumber'] as num,
      externalDocumentNumber: json['externalDocNo'] as String?,
      documentDate: json['date'] as String,
      externalDocumentDate: json['externalDocDate'] as String?,
      totalAmount: json['totalAmount'] as num,
      totalQuantity: json['totalQuantity'] as num,
      fromWarehouse: NameRefDto.fromJson(
        json['fromWarehouse'] as Map<String, dynamic>,
      ),
      toWarehouse: NameRefDto.fromJson(
        json['toWarehouse'] as Map<String, dynamic>,
      ),
      auditable: Auditable.fromJson(json['auditable'] as Map<String, dynamic>),
    );
  }

  @override
  InterWarehouseOrderListItemVm get toEntity {
    return InterWarehouseOrderListItemVm(
      id: id,
      documentSerial: documentSerial,
      documentNumber: documentNumber,
      externalDocumentNumber: externalDocumentNumber,
      documentDate: documentDate,
      externalDocumentDate: externalDocumentDate,
      totalAmount: totalAmount,
      totalQuantity: totalQuantity,
      fromWarehouse: fromWarehouse,
      toWarehouse: toWarehouse,
      auditable: auditable,
    );
  }
}

class InterWarehouseOrderHeaderDetailsDto
    extends EntityConverter<InterWarehouseOrderHeaderDetailsVm> {
  final String id;
  final String documentSerial;
  final num documentNumber;
  final String? externalDocumentNumber;
  final String documentDate;
  final String? externalDocumentDate;
  final NameRefDto fromWarehouse;
  final NameRefDto toWarehouse;
  final List<InterWarehouseOrderLineDetailsDto> details;

  const InterWarehouseOrderHeaderDetailsDto({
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

  factory InterWarehouseOrderHeaderDetailsDto.fromJson(
    Map<String, dynamic> json,
  ) {
    return InterWarehouseOrderHeaderDetailsDto(
      id: json['id'] as String,
      documentSerial: json['documentSerial'] as String,
      documentNumber: json['documentNumber'] as num,
      externalDocumentNumber: json['externalDocNo'] as String?,
      documentDate: json['date'] as String,
      externalDocumentDate: json['externalDocDate'] as String?,
      fromWarehouse: NameRefDto.fromJson(
        json['fromWarehouse'] as Map<String, dynamic>,
      ),
      toWarehouse: NameRefDto.fromJson(
        json['toWarehouse'] as Map<String, dynamic>,
      ),
      details: (json['lines'] as List<dynamic>)
          .map(
            (e) => InterWarehouseOrderLineDetailsDto.fromJson(
              e as Map<String, dynamic>,
            ),
          )
          .toList(),
    );
  }

  @override
  InterWarehouseOrderHeaderDetailsVm get toEntity {
    return InterWarehouseOrderHeaderDetailsVm(
      id: id,
      documentSerial: documentSerial,
      documentNumber: documentNumber,
      externalDocumentNumber: externalDocumentNumber,
      documentDate: documentDate,
      externalDocumentDate: externalDocumentDate,
      fromWarehouse: fromWarehouse,
      toWarehouse: toWarehouse,
      details: details.map((e) => e.toEntity).toList(),
    );
  }
}

class InterWarehouseOrderLineDetailsDto
    extends EntityConverter<InterWarehouseOrderLineDetailsVm> {
  final String id;
  final int lineNo;
  final ProductShortDto product;
  final num quantity;
  final NameRefDto stockUnit;
  final num unitPrice;
  final num amount;
  final num deliveredQuantity;
  final String? description;
  final NameRefDto? purchaseRequest;
  final bool isClosed;
  final NameRefDto? closingReason;
  final NameRefDto? project;
  final NameRefDto? responsibilityCenter;
  final List<NameRefDto> colorList;
  final List<NameRefDto> sizeList;

  const InterWarehouseOrderLineDetailsDto({
    required this.id,
    required this.lineNo,
    required this.product,
    required this.quantity,
    required this.stockUnit,
    required this.unitPrice,
    required this.amount,
    required this.deliveredQuantity,
    this.description,
    this.purchaseRequest,
    required this.isClosed,
    this.closingReason,
    this.project,
    this.responsibilityCenter,
    required this.colorList,
    required this.sizeList,
  });

  @override
  InterWarehouseOrderLineDetailsVm get toEntity {
    return InterWarehouseOrderLineDetailsVm(
      id: id,
      lineNumber: lineNo,
      product: product.toEntity,
      quantity: quantity,
      stockUnit: stockUnit,
      unitPrice: unitPrice,
      netAmount: amount,
      deliveredQuantity: deliveredQuantity,
      description: description,
      purchaseRequest: purchaseRequest,
      isClosed: isClosed,
      closingReason: closingReason,
      project: project,
      responsibilityCenter: responsibilityCenter,
      colors: colorList,
      sizes: sizeList,
    );
  }

  factory InterWarehouseOrderLineDetailsDto.fromJson(
    Map<String, dynamic> json,
  ) {
    return InterWarehouseOrderLineDetailsDto(
      id: json['id'] as String,
      lineNo: json['lineNo'] as int,
      product: ProductShortDto.fromJson(
        json['product'] as Map<String, dynamic>,
      ),
      quantity: json['quantity'] as num,
      stockUnit: NameRefDto.fromJson(
        json['stockUnit'] as Map<String, dynamic>,
      ),
      unitPrice: json['unitPrice'] as num,
      amount: json['amount'] as num,
      deliveredQuantity: json['deliveredQuantity'] as num,
      description: json['description'] as String?,
      purchaseRequest: json['purchaseRequest'] != null
          ? NameRefDto.fromJson(
              json['purchaseRequest'] as Map<String, dynamic>,
            )
          : null,
      isClosed: json['isClosed'] as bool,
      closingReason: json['closingReason'] != null
          ? NameRefDto.fromJson(
              json['closingReason'] as Map<String, dynamic>,
            )
          : null,
      project: json['project'] != null
          ? NameRefDto.fromJson(
              json['project'] as Map<String, dynamic>,
            )
          : null,
      responsibilityCenter: json['responsibilityCenter'] != null
          ? NameRefDto.fromJson(
              json['responsibilityCenter'] as Map<String, dynamic>,
            )
          : null,
      colorList: (json['colorList'] as List<dynamic>)
          .map(
            (e) => NameRefDto.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
      sizeList: (json['sizeList'] as List<dynamic>)
          .map(
            (e) => NameRefDto.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
    );
  }
}
