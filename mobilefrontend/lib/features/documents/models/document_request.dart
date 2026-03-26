import 'package:vaps_erp/features/documents/models/count_by_item.dart';

class DocumentHeaderRequest {
  const DocumentHeaderRequest({
    required this.documentDate,
    required this.documentSerial,
    this.externalDocumentNumber,
    this.externalDocumentDate,
    this.movementGroup1,
    this.movementGroup2,
    this.movementGroup3,
    this.toWarehouseId,
    this.fromWarehouseId,
    this.warehouseId,
    this.shippingWarehouseId,
    this.deliveryDate,
    this.stockTransactionType,
    this.accountId,
    this.currencyId,
    this.branchId,
    this.exchangeRate,
    this.addressId,
    this.orderDate,
    this.supplierId,
    required this.details,
  });

  final String documentDate;
  final String documentSerial;
  final String? externalDocumentNumber;
  final String? externalDocumentDate;
  final String? movementGroup1;
  final String? movementGroup2;
  final String? movementGroup3;
  final String? toWarehouseId;
  final String? fromWarehouseId;
  final String? warehouseId;
  final String? shippingWarehouseId;
  final String? deliveryDate;
  final String? stockTransactionType;
  final String? accountId;
  final String? currencyId;
  final String? branchId;
  final num? exchangeRate;
  final String? addressId;
  final String? orderDate;
  final String? supplierId;
  final List<DocumentLineRequest> details;

  const DocumentHeaderRequest.basic({
    required String documentDate,
    required String documentSerial,
    String? externalDocumentNumber,
    String? externalDocumentDate,
    String? movementGroup1,
    String? movementGroup2,
    String? movementGroup3,
    required List<DocumentLineRequest> details,
  }) : this(
         documentDate: documentDate,
         documentSerial: documentSerial,
         externalDocumentNumber: externalDocumentNumber,
         externalDocumentDate: externalDocumentDate,
         movementGroup1: movementGroup1,
         movementGroup2: movementGroup2,
         movementGroup3: movementGroup3,
         details: details,
       );

  const DocumentHeaderRequest.basicWithWarehouse({
    required String documentDate,
    required String documentSerial,
    String? externalDocumentNumber,
    String? externalDocumentDate,
    String? movementGroup1,
    String? movementGroup2,
    String? movementGroup3,
    required String warehouseId,
    required List<DocumentLineRequest> details,
  }) : this(
         documentDate: documentDate,
         documentSerial: documentSerial,
         externalDocumentNumber: externalDocumentNumber,
         externalDocumentDate: externalDocumentDate,
         movementGroup1: movementGroup1,
         movementGroup2: movementGroup2,
         movementGroup3: movementGroup3,
         warehouseId: warehouseId,
         details: details,
       );

  const DocumentHeaderRequest.saleWaybill({
    required String documentDate,
    required String documentSerial,
    String? externalDocumentNumber,
    String? externalDocumentDate,
    String? movementGroup1,
    String? movementGroup2,
    String? movementGroup3,
    required String accountId,
    required String currencyId,
    String? branchId,
    num? exchangeRate,
    required String stockTransactionType,
    required List<DocumentLineRequest> details,
  }) : this(
         documentDate: documentDate,
         documentSerial: documentSerial,
         externalDocumentNumber: externalDocumentNumber,
         externalDocumentDate: externalDocumentDate,
         movementGroup1: movementGroup1,
         movementGroup2: movementGroup2,
         movementGroup3: movementGroup3,
         accountId: accountId,
         currencyId: currencyId,
         branchId: branchId,
         exchangeRate: exchangeRate,
         stockTransactionType: stockTransactionType,
         details: details,
       );

  const DocumentHeaderRequest.interWarehouseTransfer({
    required String documentDate,
    required String documentSerial,
    String? externalDocumentNumber,
    String? externalDocumentDate,
    String? movementGroup1,
    String? movementGroup2,
    String? movementGroup3,
    required String toWarehouseId,
    required String fromWarehouseId,
    required List<DocumentLineRequest> details,
  }) : this(
         documentDate: documentDate,
         documentSerial: documentSerial,
         externalDocumentNumber: externalDocumentNumber,
         externalDocumentDate: externalDocumentDate,
         movementGroup1: movementGroup1,
         movementGroup2: movementGroup2,
         movementGroup3: movementGroup3,
         toWarehouseId: toWarehouseId,
         fromWarehouseId: fromWarehouseId,
         details: details,
       );

  const DocumentHeaderRequest.interWarehouseShipping({
    required String documentDate,
    required String documentSerial,
    String? externalDocumentNumber,
    String? externalDocumentDate,
    String? movementGroup1,
    String? movementGroup2,
    String? movementGroup3,
    required String toWarehouseId,
    required String fromWarehouseId,
    required String shippingWarehouseId,
    required List<DocumentLineRequest> details,
  }) : this(
         documentDate: documentDate,
         documentSerial: documentSerial,
         externalDocumentNumber: externalDocumentNumber,
         externalDocumentDate: externalDocumentDate,
         movementGroup1: movementGroup1,
         movementGroup2: movementGroup2,
         movementGroup3: movementGroup3,
         toWarehouseId: toWarehouseId,
         fromWarehouseId: fromWarehouseId,
         shippingWarehouseId: shippingWarehouseId,
         details: details,
       );

  Map<String, dynamic> toJson() {
    return {
      'documentDate': documentDate,
      'documentSerial': documentSerial,
      if (externalDocumentNumber != null)
        'externalDocumentNumber': externalDocumentNumber,
      if (externalDocumentDate != null)
        'externalDocumentDate': externalDocumentDate,
      if (movementGroup1 != null) 'movementGroup1': movementGroup1,
      if (movementGroup2 != null) 'movementGroup2': movementGroup2,
      if (movementGroup3 != null) 'movementGroup3': movementGroup3,
      if (toWarehouseId != null) 'toWarehouseId': toWarehouseId,
      if (fromWarehouseId != null) 'fromWarehouseId': fromWarehouseId,
      if (warehouseId != null) 'warehouseId': warehouseId,
      if (shippingWarehouseId != null)
        'shippingWarehouseId': shippingWarehouseId,
      if (deliveryDate != null) 'deliveryDate': deliveryDate,
      if (stockTransactionType != null)
        'stockTransactionType': stockTransactionType,
      if (accountId != null) 'accountId': accountId,
      if (currencyId != null) 'currencyId': currencyId,
      if (branchId != null) 'branchId': branchId,
      if (exchangeRate != null) 'exchangeRate': exchangeRate,
      if (addressId != null) 'addressId': addressId,
      if (orderDate != null) 'orderDate': orderDate,
      if (supplierId != null) 'supplierId': supplierId,
      'details': details.map((detail) => detail.toJson()).toList(),
    };
  }

  // ВРЕМЕННО: на стороне бэкенда используются другие имена полей.
  Map<String, dynamic> toJsonInterWarehouseOrder() {
    return {
      'date': documentDate,
      'documentSerial': documentSerial,
      if (externalDocumentNumber != null)
        'externalDocNo': externalDocumentNumber,
      if (externalDocumentDate != null) 'externalDocDate': externalDocumentDate,
      if (toWarehouseId != null) 'toWarehouseId': toWarehouseId,
      if (fromWarehouseId != null) 'fromWarehouseId': fromWarehouseId,
      'lines': details
          .map((detail) => detail.toJsonInterWarehouseOrder())
          .toList(),
    };
  }
}

class DocumentLineRequest {
  final int lineNumber;
  final String? productId;
  final num quantity;
  final String? stockUnitId;
  final num? unitPrice;
  final num? subTotal;
  final num? netAmount;
  final String? batchId;
  final String? responsibilityCenterId;
  final String? projectId;
  final String? lineDescription;
  final bool? isDelivered;
  final String? fromWarehouseId;
  final String? toWarehouseId;
  final num? netWeight;
  final String? expenseId;
  final List<String>? serialNumbers;
  final List<CountByItem>? colors;
  final num? discountAmount;
  final num? promotionAmount;
  final num? giftAmount;
  final String? vatTypeId;
  final num? vatAmount;
  final String? exciseTaxTypeId;
  final num? exciseTaxAmount;
  final num? roadTaxAmount;
  final String? omvTaxTypeId;
  final num? omvTaxAmount;
  final String? priceTypeId;
  final String? salesPersonId;
  final String? responsiblePersonId;
  final num? expenseAmount1;
  final num? expenseAmount2;
  final num? expenseAmount3;
  final List<CountByItem>? sizes;
  final num? deliveredQuantity;
  final String? purchaseRequestId;
  final bool? isClosed;
  final String? closingReasonId;
  final int? stockMovementType;
  final int? itemType;
  final String? itemId;
  final String? approvedUserId;
  final bool? isConfirmed;
  final String? deliveryTypeId;
  final String? description;
  final String? currencyId;
  final int? exchangeRate;
  final String? saleOfferId;
  final String? warehouseId;
  final String? unitId;
  final num? discount;
  final String? deliveryDate;
  final String? importDocumentId;
  final String? purchaseOfferId;

  const DocumentLineRequest({
    required this.lineNumber,
    this.productId,
    required this.quantity,
    this.stockUnitId,
    this.unitPrice,
    this.subTotal,
    this.netAmount,
    this.batchId,
    this.responsibilityCenterId,
    this.projectId,
    this.lineDescription,
    this.isDelivered,
    this.fromWarehouseId,
    this.toWarehouseId,
    this.netWeight,
    this.expenseId,
    this.discountAmount,
    this.promotionAmount,
    this.giftAmount,
    this.vatTypeId,
    this.vatAmount,
    this.exciseTaxTypeId,
    this.exciseTaxAmount,
    this.roadTaxAmount,
    this.omvTaxTypeId,
    this.omvTaxAmount,
    this.priceTypeId,
    this.salesPersonId,
    this.expenseAmount1,
    this.expenseAmount2,
    this.expenseAmount3,
    this.serialNumbers,
    this.colors,
    this.sizes,
    this.deliveredQuantity,
    this.isClosed,
    this.purchaseRequestId,
    this.closingReasonId,
    this.stockMovementType,
    this.itemType,
    this.itemId,
    this.approvedUserId,
    this.isConfirmed,
    this.deliveryTypeId,
    this.description,
    this.currencyId,
    this.exchangeRate,
    this.saleOfferId,
    this.warehouseId,
    this.unitId,
    this.discount,
    this.deliveryDate,
    this.responsiblePersonId,
    this.importDocumentId,
    this.purchaseOfferId,
  });

  const DocumentLineRequest.waybillFromWarehouse({
    required int lineNumber,
    required String productId,
    required num quantity,
    required String stockUnitId,
    required num unitPrice,
    required num subTotal,
    required num netAmount,
    String? responsibilityCenterId,
    String? projectId,
    String? lineDescription,
    required String fromWarehouseId,
    required num netWeight,
    num? discountAmount,
    num? promotionAmount,
    num? giftAmount,
    String? vatTypeId,
    num? vatAmount,
    String? exciseTaxTypeId,
    num? exciseTaxAmount,
    num? roadTaxAmount,
    String? omvTaxTypeId,
    num? omvTaxAmount,
    required String priceTypeId,
    String? salesPersonId,
    num? expenseAmount1,
    num? expenseAmount2,
    num? expenseAmount3,
    List<String>? serialNumbers,
    List<CountByItem>? colors,
    List<CountByItem>? sizes,
  }) : this(
         lineNumber: lineNumber,
         productId: productId,
         quantity: quantity,
         stockUnitId: stockUnitId,
         unitPrice: unitPrice,
         subTotal: subTotal,
         netAmount: netAmount,
         responsibilityCenterId: responsibilityCenterId,
         projectId: projectId,
         lineDescription: lineDescription,
         fromWarehouseId: fromWarehouseId,
         netWeight: netWeight,
         discountAmount: discountAmount,
         promotionAmount: promotionAmount,
         giftAmount: giftAmount,
         vatTypeId: vatTypeId,
         vatAmount: vatAmount,
         exciseTaxTypeId: exciseTaxTypeId,
         exciseTaxAmount: exciseTaxAmount,
         roadTaxAmount: roadTaxAmount,
         omvTaxTypeId: omvTaxTypeId,
         omvTaxAmount: omvTaxAmount,
         priceTypeId: priceTypeId,
         salesPersonId: salesPersonId,
         expenseAmount1: expenseAmount1,
         expenseAmount2: expenseAmount2,
         expenseAmount3: expenseAmount3,
         serialNumbers: serialNumbers,
         colors: colors,
         sizes: sizes,
       );

  const DocumentLineRequest.waybillToWarehouse({
    required int lineNumber,
    required String productId,
    required num quantity,
    required String stockUnitId,
    required num unitPrice,
    required num subTotal,
    required num netAmount,
    String? responsibilityCenterId,
    String? projectId,
    String? lineDescription,
    required String toWarehouseId,
    required num netWeight,
    num? discountAmount,
    num? promotionAmount,
    num? giftAmount,
    String? vatTypeId,
    num? vatAmount,
    String? exciseTaxTypeId,
    num? exciseTaxAmount,
    num? roadTaxAmount,
    String? omvTaxTypeId,
    num? omvTaxAmount,
    required String priceTypeId,
    String? salesPersonId,
    num? expenseAmount1,
    num? expenseAmount2,
    num? expenseAmount3,
    List<String>? serialNumbers,
    List<CountByItem>? colors,
    List<CountByItem>? sizes,
  }) : this(
         lineNumber: lineNumber,
         productId: productId,
         quantity: quantity,
         stockUnitId: stockUnitId,
         unitPrice: unitPrice,
         subTotal: subTotal,
         netAmount: netAmount,
         responsibilityCenterId: responsibilityCenterId,
         projectId: projectId,
         lineDescription: lineDescription,
         toWarehouseId: toWarehouseId,
         netWeight: netWeight,
         discountAmount: discountAmount,
         promotionAmount: promotionAmount,
         giftAmount: giftAmount,
         vatTypeId: vatTypeId,
         vatAmount: vatAmount,
         exciseTaxTypeId: exciseTaxTypeId,
         exciseTaxAmount: exciseTaxAmount,
         roadTaxAmount: roadTaxAmount,
         omvTaxTypeId: omvTaxTypeId,
         omvTaxAmount: omvTaxAmount,
         priceTypeId: priceTypeId,
         salesPersonId: salesPersonId,
         expenseAmount1: expenseAmount1,
         expenseAmount2: expenseAmount2,
         expenseAmount3: expenseAmount3,
         serialNumbers: serialNumbers,
         colors: colors,
         sizes: sizes,
       );

  const DocumentLineRequest.warehouseEntry({
    required int lineNumber,
    required String productId,
    required num quantity,
    required String stockUnitId,
    required num unitPrice,
    required num subTotal,
    required num netAmount,
    String? responsibilityCenterId,
    String? projectId,
    String? lineDescription,
    required String toWarehouseId,
    List<String>? serialNumbers,
    List<CountByItem>? colors,
    List<CountByItem>? sizes,
  }) : this(
         lineNumber: lineNumber,
         productId: productId,
         quantity: quantity,
         stockUnitId: stockUnitId,
         unitPrice: unitPrice,
         subTotal: subTotal,
         netAmount: netAmount,
         responsibilityCenterId: responsibilityCenterId,
         projectId: projectId,
         lineDescription: lineDescription,
         toWarehouseId: toWarehouseId,
         serialNumbers: serialNumbers,
         colors: colors,
         sizes: sizes,
       );

  const DocumentLineRequest.countEntryWarehouse({
    required int lineNumber,
    required String productId,
    required num quantity,
    required String stockUnitId,
    required num unitPrice,
    required num subTotal,
    required num netAmount,
    required num netWeight,
    String? responsibilityCenterId,
    String? projectId,
    String? lineDescription,
    required String toWarehouseId,
    required String expenseId,
    List<String>? serialNumbers,
    List<CountByItem>? colors,
    List<CountByItem>? sizes,
  }) : this(
         lineNumber: lineNumber,
         productId: productId,
         quantity: quantity,
         stockUnitId: stockUnitId,
         unitPrice: unitPrice,
         subTotal: subTotal,
         netAmount: netAmount,
         netWeight: netWeight,
         responsibilityCenterId: responsibilityCenterId,
         projectId: projectId,
         lineDescription: lineDescription,
         toWarehouseId: toWarehouseId,
         expenseId: expenseId,
         serialNumbers: serialNumbers,
         colors: colors,
         sizes: sizes,
       );

  const DocumentLineRequest.transferExitWarehouse({
    required int lineNumber,
    required String productId,
    required num quantity,
    required String stockUnitId,
    required num unitPrice,
    required num subTotal,
    required num netAmount,
    String? responsibilityCenterId,
    String? projectId,
    String? lineDescription,
    required String fromWarehouseId,
    List<String>? serialNumbers,
    List<CountByItem>? colors,
    List<CountByItem>? sizes,
  }) : this(
         lineNumber: lineNumber,
         productId: productId,
         quantity: quantity,
         stockUnitId: stockUnitId,
         unitPrice: unitPrice,
         subTotal: subTotal,
         netAmount: netAmount,
         responsibilityCenterId: responsibilityCenterId,
         projectId: projectId,
         lineDescription: lineDescription,
         fromWarehouseId: fromWarehouseId,
         serialNumbers: serialNumbers,
         colors: colors,
         sizes: sizes,
       );

  const DocumentLineRequest.interWarehouseTransfer({
    required int lineNumber,
    required String productId,
    required num quantity,
    required String stockUnitId,
    required num unitPrice,
    required num subTotal,
    required num netAmount,
    String? responsibilityCenterId,
    String? projectId,
    String? lineDescription,
    List<String>? serialNumbers,
    List<CountByItem>? colors,
    List<CountByItem>? sizes,
  }) : this(
         lineNumber: lineNumber,
         productId: productId,
         quantity: quantity,
         stockUnitId: stockUnitId,
         unitPrice: unitPrice,
         subTotal: subTotal,
         netAmount: netAmount,
         responsibilityCenterId: responsibilityCenterId,
         projectId: projectId,
         lineDescription: lineDescription,
         serialNumbers: serialNumbers,
         colors: colors,
         sizes: sizes,
       );

  const DocumentLineRequest.interWarehouseShipping({
    required int lineNumber,
    required String productId,
    required num quantity,
    required String stockUnitId,
    required num unitPrice,
    required num subTotal,
    required num netAmount,
    required bool isDelivered,
    String? responsibilityCenterId,
    String? projectId,
    String? lineDescription,
    List<String>? serialNumbers,
    List<CountByItem>? colors,
    List<CountByItem>? sizes,
  }) : this(
         lineNumber: lineNumber,
         productId: productId,
         quantity: quantity,
         stockUnitId: stockUnitId,
         unitPrice: unitPrice,
         subTotal: subTotal,
         netAmount: netAmount,
         isDelivered: isDelivered,
         responsibilityCenterId: responsibilityCenterId,
         projectId: projectId,
         lineDescription: lineDescription,
         serialNumbers: serialNumbers,
         colors: colors,
         sizes: sizes,
       );

  const DocumentLineRequest.countExitWarehouse({
    required int lineNumber,
    required String productId,
    required num quantity,
    required String stockUnitId,
    required num unitPrice,
    required num subTotal,
    required num netAmount,
    String? responsibilityCenterId,
    String? projectId,
    String? lineDescription,
    required num netWeight,
    required String fromWarehouseId,
    required String expenseId,
    List<String>? serialNumbers,
    List<CountByItem>? colors,
    List<CountByItem>? sizes,
  }) : this(
         lineNumber: lineNumber,
         productId: productId,
         quantity: quantity,
         stockUnitId: stockUnitId,
         unitPrice: unitPrice,
         subTotal: subTotal,
         netAmount: netAmount,
         netWeight: netWeight,
         responsibilityCenterId: responsibilityCenterId,
         projectId: projectId,
         lineDescription: lineDescription,
         fromWarehouseId: fromWarehouseId,
         expenseId: expenseId,
         serialNumbers: serialNumbers,
         colors: colors,
         sizes: sizes,
       );

  const DocumentLineRequest.interWarehouseOrder({
    required int lineNumber,
    required String productId,
    required num quantity,
    required String stockUnitId,
    required num unitPrice,
    required num netAmount,
    required num deliveredQuantity,
    required bool isClosed,
    String? purchaseRequestId,
    String? closingReasonId,
    String? responsibilityCenterId,
    String? projectId,
    String? lineDescription,
    List<CountByItem>? colors,
    List<CountByItem>? sizes,
  }) : this(
         lineNumber: lineNumber,
         productId: productId,
         quantity: quantity,
         stockUnitId: stockUnitId,
         unitPrice: unitPrice,
         netAmount: netAmount,
         deliveredQuantity: deliveredQuantity,
         isClosed: isClosed,
         purchaseRequestId: purchaseRequestId,
         closingReasonId: closingReasonId,
         responsibilityCenterId: responsibilityCenterId,
         projectId: projectId,
         lineDescription: lineDescription,
         colors: colors,
         sizes: sizes,
       );

  const DocumentLineRequest.productTransferSlip({
    required int lineNumber,
    required String productId,
    required num quantity,
    required String stockUnitId,
    required num unitPrice,
    required num subTotal,
    required num netAmount,
    required int stockMovementType,
    String? responsibilityCenterId,
    String? projectId,
    String? lineDescription,
    List<String>? serialNumbers,
    List<CountByItem>? colors,
    List<CountByItem>? sizes,
  }) : this(
         lineNumber: lineNumber,
         productId: productId,
         quantity: quantity,
         stockUnitId: stockUnitId,
         unitPrice: unitPrice,
         subTotal: subTotal,
         netAmount: netAmount,
         stockMovementType: stockMovementType,
         responsibilityCenterId: responsibilityCenterId,
         projectId: projectId,
         lineDescription: lineDescription,
         serialNumbers: serialNumbers,
         colors: colors,
         sizes: sizes,
       );

  Map<String, dynamic> toJson() {
    return {
      'lineNumber': lineNumber,
      if (productId != null) 'productId': productId,
      'quantity': quantity,
      if (stockUnitId != null) 'stockUnitId': stockUnitId,
      if (unitPrice != null) 'unitPrice': unitPrice,
      if (subTotal != null) 'subTotal': subTotal,
      if (netAmount != null) 'netAmount': netAmount,
      if (unitId != null) 'unitId': unitId,
      if (batchId != null) 'batchId': batchId,
      if (responsibilityCenterId != null)
        'responsibilityCenterId': responsibilityCenterId,
      if (projectId != null) 'projectId': projectId,
      if (lineDescription != null) 'lineDescription': lineDescription,
      if (isDelivered != null) 'isDelivered': isDelivered,
      if (fromWarehouseId != null) 'fromWarehouseId': fromWarehouseId,
      if (toWarehouseId != null) 'toWarehouseId': toWarehouseId,
      if (netWeight != null) 'netWeight': netWeight,
      if (expenseId != null) 'expenseId': expenseId,
      if (discountAmount != null) 'discountAmount': discountAmount,
      if (promotionAmount != null) 'promotionAmount': promotionAmount,
      if (giftAmount != null) 'giftAmount': giftAmount,
      if (vatTypeId != null) 'vatTypeId': vatTypeId,
      if (vatAmount != null) 'vatAmount': vatAmount,
      if (exciseTaxTypeId != null) 'exciseTaxTypeId': exciseTaxTypeId,
      if (exciseTaxAmount != null) 'exciseTaxAmount': exciseTaxAmount,
      if (roadTaxAmount != null) 'roadTaxAmount': roadTaxAmount,
      if (omvTaxTypeId != null) 'omvTaxTypeId': omvTaxTypeId,
      if (omvTaxAmount != null) 'omvTaxAmount': omvTaxAmount,
      if (priceTypeId != null) 'priceTypeId': priceTypeId,
      if (salesPersonId != null) 'salesPersonId': salesPersonId,
      if (expenseAmount1 != null) 'expenseAmount1': expenseAmount1,
      if (expenseAmount2 != null) 'expenseAmount2': expenseAmount2,
      if (expenseAmount3 != null) 'expenseAmount3': expenseAmount3,
      if (serialNumbers != null) 'serialNumbers': serialNumbers,
      if (colors != null) 'colors': colors!.map((e) => e.toJson()).toList(),
      if (sizes != null) 'sizes': sizes!.map((e) => e.toJson()).toList(),
      if (deliveredQuantity != null) 'deliveredQuantity': deliveredQuantity,
      if (purchaseRequestId != null) 'purchaseRequestId': purchaseRequestId,
      if (isClosed != null) 'isClosed': isClosed,
      if (closingReasonId != null) 'closingReasonId': closingReasonId,
      if (stockMovementType != null) 'stockMovementType': stockMovementType,
      if (itemType != null) 'itemType': itemType,
      if (itemId != null) 'itemId': itemId,
      if (approvedUserId != null) 'approvedUserId': approvedUserId,
      if (isConfirmed != null) 'isConfirmed': isConfirmed,
      if (deliveryTypeId != null) 'deliveryTypeId': deliveryTypeId,
      if (description != null) 'description': description,
      if (currencyId != null) 'currencyId': currencyId,
      if (exchangeRate != null) 'exchangeRate': exchangeRate,
      if (saleOfferId != null) 'saleOfferId': saleOfferId,
      if (warehouseId != null) 'warehouseId': warehouseId,
      if (discount != null) 'discount': discount,
      if (deliveryDate != null) 'deliveryDate': deliveryDate,
      if (responsiblePersonId != null)
        'responsiblePersonId': responsiblePersonId,
      if (importDocumentId != null) 'importDocumentId': importDocumentId,
      if (purchaseOfferId != null) 'purchaseOfferId': purchaseOfferId,
    };
  }

  // ВРЕМЕННО: на стороне бэкенда используются другие имена полей.
  Map<String, dynamic> toJsonInterWarehouseOrder() {
    return {
      'lineNo': lineNumber,
      'productId': productId,
      'quantity': quantity,
      'stockUnitId': stockUnitId,
      'unitPrice': unitPrice,
      'amount': netAmount,
      if (deliveredQuantity != null)
        'deliveredQuantity': deliveredQuantity, // 0
      if (purchaseRequestId != null)
        'purchaseRequestId': purchaseRequestId, // null
      if (isClosed != null) 'isClosed': isClosed, // false
      if (closingReasonId != null) 'closingReasonId': closingReasonId, // null
      if (responsibilityCenterId != null)
        'responsibilityCenterId': responsibilityCenterId,
      if (projectId != null) 'projectId': projectId,
      if (lineDescription != null) 'description': lineDescription,
      if (netWeight != null) 'netWeight': netWeight,
      if (colors != null) 'colors': colors!.map((e) => e.toJson()).toList(),
      if (sizes != null) 'sizes': sizes!.map((e) => e.toJson()).toList(),
    };
  }
}
