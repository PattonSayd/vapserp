import 'package:vaps_erp/core/services/api/helper_models/entity_converter.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/services/api/helper_models/response_wrapper.dart';
import 'package:vaps_erp/features/products/data/dto/product_short_dto.dart';
import 'package:vaps_erp/features/stock_management/documents/inter_warehouse_shipping/domain/inter_warehouse_shipping_vm.dart';

class InterWarehouseShippingListItemDto
    extends EntityConverter<InterWarehouseShippingListItemVm> {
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

  const InterWarehouseShippingListItemDto({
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
    required this.shippingWarehouse,
    required this.toWarehouse,
    required this.auditable,
  });

  factory InterWarehouseShippingListItemDto.fromJson(
    Map<String, dynamic> json,
  ) {
    return InterWarehouseShippingListItemDto(
      id: json['id'] as String,
      documentSerial: json['documentSerial'] as String,
      documentNumber: json['documentNumber'] as num,
      externalDocumentNumber: json['externalDocumentNumber'] as String?,
      documentDate: json['documentDate'] as String,
      externalDocumentDate: json['externalDocumentDate'] as String?,
      totalAmount: json['totalAmount'] as num,
      totalQuantity: json['totalQuantity'] as num,
      documentType: json['documentType'] as int,
      fromWarehouse: NameRefDto.fromJson(
        json['fromWarehouse'] as Map<String, dynamic>,
      ),
      toWarehouse: NameRefDto.fromJson(
        json['toWarehouse'] as Map<String, dynamic>,
      ),
      shippingWarehouse: NameRefDto.fromJson(
        json['shippingWarehouse'] as Map<String, dynamic>,
      ),
      auditable: Auditable.fromJson(json['auditable'] as Map<String, dynamic>),
    );
  }

  @override
  InterWarehouseShippingListItemVm get toEntity {
    return InterWarehouseShippingListItemVm(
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
      shippingWarehouse: shippingWarehouse,
      documentType: documentType,
      auditable: auditable,
    );
  }
}

class InterWarehouseShippingHeaderDetailsDto
    extends EntityConverter<InterWarehouseShippingHeaderDetailsVm> {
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
  final List<InterWarehouseShippingLineDetailsDto> details;

  const InterWarehouseShippingHeaderDetailsDto({
    required this.id,
    required this.documentSerial,
    required this.documentNumber,
    this.externalDocumentNumber,
    required this.documentDate,
    this.externalDocumentDate,
    required this.totalAmount,
    required this.totalQuantity,
    required this.documentType,
    required this.fromWarehouse,
    required this.toWarehouse,
    required this.shippingWarehouse,
    required this.details,
  });

  factory InterWarehouseShippingHeaderDetailsDto.fromJson(
    Map<String, dynamic> json,
  ) {
    return InterWarehouseShippingHeaderDetailsDto(
      id: json['id'] as String,
      documentSerial: json['documentSerial'] as String,
      documentNumber: json['documentNumber'] as num,
      externalDocumentNumber: json['externalDocumentNumber'] as String?,
      documentDate: json['documentDate'] as String,
      externalDocumentDate: json['externalDocumentDate'] as String?,
      documentType: json['documentType'] as int,
      totalAmount: json['totalAmount'] as num,
      totalQuantity: json['totalQuantity'] as num,
      fromWarehouse: NameRefDto.fromJson(
        json['fromWarehouse'] as Map<String, dynamic>,
      ),
      toWarehouse: NameRefDto.fromJson(
        json['toWarehouse'] as Map<String, dynamic>,
      ),
      shippingWarehouse: NameRefDto.fromJson(
        json['shippingWarehouse'] as Map<String, dynamic>,
      ),
      details: (json['details'] as List<dynamic>)
          .map(
            (e) => InterWarehouseShippingLineDetailsDto.fromJson(
              e as Map<String, dynamic>,
            ),
          )
          .toList(),
    );
  }

  @override
  InterWarehouseShippingHeaderDetailsVm get toEntity {
    return InterWarehouseShippingHeaderDetailsVm(
      id: id,
      documentSerial: documentSerial,
      documentNumber: documentNumber,
      externalDocumentNumber: externalDocumentNumber,
      documentDate: documentDate,
      externalDocumentDate: externalDocumentDate,
      totalAmount: totalAmount,
      totalQuantity: totalQuantity,
      documentType: documentType,
      fromWarehouse: fromWarehouse,
      toWarehouse: toWarehouse,
      shippingWarehouse: shippingWarehouse,
      details: details.map((e) => e.toEntity).toList(),
    );
  }
}

class InterWarehouseShippingLineDetailsDto
    extends EntityConverter<InterWarehouseShippingLineDetailsVm> {
  final String id;
  final int lineNumber;
  final ProductShortDto product;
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

  const InterWarehouseShippingLineDetailsDto({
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

  @override
  InterWarehouseShippingLineDetailsVm get toEntity {
    return InterWarehouseShippingLineDetailsVm(
      id: id,
      lineNumber: lineNumber,
      product: product.toEntity,
      quantity: quantity,
      stockUnit: stockUnit,
      unitPrice: unitPrice,
      subTotal: subTotal,
      netAmount: netAmount,
      responsibilityCenter: responsibilityCenter,
      project: project,
      costPrice: costPrice,
      description: description,
      batchId: batchId,
      serialNumbers: serialNumbers,
      sizes: sizes,
      colors: colors,
      isDelivered: isDelivered,
    );
  }

  factory InterWarehouseShippingLineDetailsDto.fromJson(
    Map<String, dynamic> json,
  ) {
    return InterWarehouseShippingLineDetailsDto(
      id: json['id'] as String,
      lineNumber: json['lineNumber'] as int,
      product: ProductShortDto.fromJson(
        json['product'] as Map<String, dynamic>,
      ),
      quantity: json['quantity'] as num,
      stockUnit: NameRefDto.fromJson(json['stockUnit'] as Map<String, dynamic>),
      unitPrice: json['unitPrice'] as num,
      subTotal: json['subTotal'] as num,
      netAmount: json['netAmount'] as num,
      costPrice: json['costPrice'] as num?,
      responsibilityCenter: json['responsibilityCenter'] != null
          ? NameRefDto.fromJson(
              json['responsibilityCenter'] as Map<String, dynamic>,
            )
          : null,
      project: json['project'] != null
          ? NameRefDto.fromJson(json['project'] as Map<String, dynamic>)
          : null,
      description: json['description'] as String?,
      batchId: json['batchId'] as String?,
      serialNumbers: (json['serialNumberList'] as List<dynamic>)
          .map((e) => NameRefDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      sizes: (json['sizeList'] as List<dynamic>)
          .map(
            (e) => NameRefDto.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
      colors: (json['colorList'] as List<dynamic>)
          .map(
            (e) => NameRefDto.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
      isDelivered: json['isDelivered'] as bool,
    );
  }
}
