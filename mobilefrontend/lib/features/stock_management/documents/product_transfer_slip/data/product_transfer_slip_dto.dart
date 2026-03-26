import 'package:vaps_erp/core/services/api/helper_models/entity_converter.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/services/api/helper_models/response_wrapper.dart';
import 'package:vaps_erp/features/documents/models/document_type.dart';
import 'package:vaps_erp/features/products/data/dto/product_short_dto.dart';
import 'package:vaps_erp/features/stock_management/documents/product_transfer_slip/domain/product_transfer_slip_vm.dart';

class ProductTransferSlipListItemDto
    extends EntityConverter<ProductTransferSlipListItemVm> {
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

  const ProductTransferSlipListItemDto({
    required this.id,
    required this.documentSerial,
    required this.documentNumber,
    this.externalDocumentNumber,
    required this.documentDate,
    this.externalDocumentDate,
    required this.totalAmount,
    required this.totalQuantity,
    required this.documentType,
    required this.auditable,
  });

  factory ProductTransferSlipListItemDto.fromJson(
    Map<String, dynamic> json,
  ) {
    return ProductTransferSlipListItemDto(
      id: json['id'] as String,
      documentSerial: json['documentSerial'] as String,
      documentNumber: json['documentNumber'] as num,
      externalDocumentNumber: json['externalDocumentNumber'] as String?,
      documentDate: json['documentDate'] as String,
      externalDocumentDate: json['externalDocumentDate'] as String?,
      documentType: json['documentType'] as int,
      totalAmount: json['totalAmount'] as num,
      totalQuantity: json['totalQuantity'] as num,
      auditable: Auditable.fromJson(
        json['auditable'] as Map<String, dynamic>,
      ),
    );
  }

  @override
  ProductTransferSlipListItemVm get toEntity {
    return ProductTransferSlipListItemVm(
      id: id,
      documentSerial: documentSerial,
      documentNumber: documentNumber,
      externalDocumentNumber: externalDocumentNumber,
      documentDate: documentDate,
      externalDocumentDate: externalDocumentDate,
      totalAmount: totalAmount,
      totalQuantity: totalQuantity,
      documentType: DocumentType.fromValue(documentType),
      auditable: auditable,
    );
  }
}

class ProductTransferSlipHeaderDetailsDto
    extends EntityConverter<ProductTransferSlipHeaderDetailsVm> {
  final String id;
  final int documentType;
  final bool isReturn;
  final String documentSerial;
  final num documentNumber;
  final String? externalDocumentNumber;
  final String documentDate;
  final String? externalDocumentDate;
  final num totalAmount;
  final num totalQuantity;
  final NameRefDto warehouse;
  final List<ProductTransferSlipLineDetailsDto> details;

  const ProductTransferSlipHeaderDetailsDto({
    required this.id,
    required this.isReturn,
    required this.documentSerial,
    required this.documentNumber,
    this.externalDocumentNumber,
    required this.documentDate,
    this.externalDocumentDate,
    required this.totalAmount,
    required this.totalQuantity,
    required this.documentType,
    required this.warehouse,
    required this.details,
  });

  factory ProductTransferSlipHeaderDetailsDto.fromJson(
    Map<String, dynamic> json,
  ) {
    return ProductTransferSlipHeaderDetailsDto(
      id: json['id'] as String,
      documentSerial: json['documentSerial'] as String,
      documentNumber: json['documentNumber'] as num,
      externalDocumentNumber: json['externalDocumentNumber'] as String?,
      documentDate: json['documentDate'] as String,
      externalDocumentDate: json['externalDocumentDate'] as String?,
      documentType: json['documentType'] as int,
      totalAmount: json['totalAmount'] as num,
      totalQuantity: json['totalQuantity'] as num,
      warehouse: NameRefDto.fromJson(
        json['warehouse'] as Map<String, dynamic>,
      ),
      isReturn: json['isReturn'] as bool,
      details: (json['details'] as List<dynamic>)
          .map(
            (e) => ProductTransferSlipLineDetailsDto.fromJson(
              e as Map<String, dynamic>,
            ),
          )
          .toList(),
    );
  }

  @override
  ProductTransferSlipHeaderDetailsVm get toEntity {
    return ProductTransferSlipHeaderDetailsVm(
      id: id,
      documentType: DocumentType.fromValue(documentType),
      isReturn: isReturn,
      documentSerial: documentSerial,
      documentNumber: documentNumber,
      externalDocumentNumber: externalDocumentNumber,
      documentDate: documentDate,
      externalDocumentDate: externalDocumentDate,
      totalAmount: totalAmount,
      totalQuantity: totalQuantity,
      warehouse: warehouse,
      details: details.map((e) => e.toEntity).toList(),
    );
  }
}

class ProductTransferSlipLineDetailsDto
    extends EntityConverter<ProductTransferSlipLineDetailsVm> {
  final String id;
  final int lineNumber;
  final ProductShortDto product;
  final num quantity;
  final NameRefDto stockUnit;
  final num unitPrice;
  final num subTotal;
  final num netAmount;
  final String? description;
  final String? batchId;
  final NameRefDto? fromWarehouse;
  final NameRefDto? toWarehouse;
  final NameRefDto? responsibilityCenter;
  final NameRefDto? project;
  final List<NameRefDto> serialNumbers;

  final List<NameRefDto> sizes;
  final List<NameRefDto> colors;

  const ProductTransferSlipLineDetailsDto({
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

  @override
  ProductTransferSlipLineDetailsVm get toEntity {
    return ProductTransferSlipLineDetailsVm(
      id: id,
      lineNumber: lineNumber,
      product: product.toEntity,
      quantity: quantity,
      stockUnit: stockUnit,
      unitPrice: unitPrice,
      subTotal: subTotal,
      netAmount: netAmount,
      description: description,
      batchId: batchId,
      fromWarehouse: fromWarehouse,
      toWarehouse: toWarehouse,
      serialNumbers: serialNumbers,
      sizes: sizes,
      colors: colors,
      responsibilityCenter: responsibilityCenter,
      project: project,
    );
  }

  factory ProductTransferSlipLineDetailsDto.fromJson(
    Map<String, dynamic> json,
  ) {
    return ProductTransferSlipLineDetailsDto(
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
      fromWarehouse: json['fromWarehouse'] != null
          ? NameRefDto.fromJson(
              json['fromWarehouse'] as Map<String, dynamic>,
            )
          : null,
      toWarehouse: json['toWarehouse'] != null
          ? NameRefDto.fromJson(
              json['toWarehouse'] as Map<String, dynamic>,
            )
          : null,
      description: json['lineDescription'] as String?,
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
      responsibilityCenter: json['responsibilityCenter'] != null
          ? NameRefDto.fromJson(
              json['responsibilityCenter'] as Map<String, dynamic>,
            )
          : null,
      project: json['project'] != null
          ? NameRefDto.fromJson(
              json['project'] as Map<String, dynamic>,
            )
          : null,
    );
  }
}
