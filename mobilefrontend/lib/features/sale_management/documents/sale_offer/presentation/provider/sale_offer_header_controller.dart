import 'package:equatable/equatable.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaps_erp/core/extensions/date_time_extension.dart';
import 'package:vaps_erp/core/mixins/customer_mixin.dart';

import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/services/api/helper_models/nullable.dart';
import 'package:vaps_erp/features/documents/customer/domain/customer.dart';
import 'package:vaps_erp/features/documents/models/count_by_item.dart';
import 'package:vaps_erp/features/documents/models/document_request.dart';
import 'package:vaps_erp/features/documents/models/form_state_base.dart';
import 'package:vaps_erp/features/purchasing_management/documents/purchase_offer/presentation/provider/purchase_offer_form_controller.dart';
import 'package:vaps_erp/features/sale_management/documents/received_order/presentation/provider/expense_form_controller.dart';
import 'package:vaps_erp/features/sale_management/documents/received_order/presentation/provider/fixed_asset_form_controller.dart';
import 'package:vaps_erp/features/sale_management/documents/received_order/presentation/provider/service_form_controller.dart';
import 'package:vaps_erp/features/documents/store_branch/domain/store_branch.dart';
import 'package:vaps_erp/features/sale_management/documents/sale_offer/presentation/provider/sale_offer_form_controller.dart';
import 'package:vaps_erp/features/warehouses/domain/warehouse.dart';

part 'sale_offer_header_controller.g.dart';

class SaleOfferHeaderState with EquatableMixin, CustomerMixin {
  @override
  final Customer? customer;

  @override
  final StoreBranch? branch;

  final String? docSerial;
  final String? externalDocNo;
  final DateTime? docDateTime;
  final DateTime? externalDocDateTime;
  final Warehouse? warehouse;
  final NameRef? project;
  final NameRef? respCenter;
  final List<FormStateBase> forms;

  num get sumFormsSubtotal {
    return forms.fold<num>(0, (sum, item) => sum + item.subTotal);
  }

  num sumQtyFromBasket(String id) {
    return forms
        .whereType<ProductFormStateBase>()
        .where((f) => f.product.id == id)
        .fold<num>(0, (sum, f) => sum + f.multiplyQtyCountByCoef);
  }

  factory SaleOfferHeaderState.initial() => SaleOfferHeaderState(
    docDateTime: DateTime.now(),
  );

  const SaleOfferHeaderState({
    this.docSerial,
    this.externalDocNo,
    this.docDateTime,
    this.externalDocDateTime,
    this.branch,
    this.customer,
    this.warehouse,
    this.project,
    this.respCenter,
    this.forms = const <FormStateBase>[],
  });

  SaleOfferHeaderState copyWith({
    String? docSerial,
    Nullable<String>? externalDocNo,
    DateTime? docDateTime,
    Nullable<DateTime>? externalDocDateTime,
    Nullable<StoreBranch>? branch,
    Customer? customer,
    Warehouse? warehouse,
    Nullable<NameRef>? project,
    Nullable<NameRef>? respCenter,
    List<FormStateBase>? forms,
  }) {
    return SaleOfferHeaderState(
      docSerial: docSerial ?? this.docSerial,
      externalDocNo: externalDocNo != null
          ? externalDocNo.value
          : this.externalDocNo,
      docDateTime: docDateTime ?? this.docDateTime,
      externalDocDateTime: externalDocDateTime != null
          ? externalDocDateTime.value
          : this.externalDocDateTime,
      branch: branch != null ? branch.value : this.branch,
      customer: customer ?? this.customer,
      warehouse: warehouse ?? this.warehouse,
      project: project != null ? project.value : this.project,
      respCenter: respCenter != null ? respCenter.value : this.respCenter,
      forms: forms ?? this.forms,
    );
  }

  DocumentHeaderRequest createRequest() {
    return DocumentHeaderRequest(
      documentSerial: docSerial!,
      externalDocumentNumber: externalDocNo,
      documentDate: docDateTime!.toParce(),
      externalDocumentDate: externalDocDateTime?.toParce(),
      accountId: customer!.id,
      // branchId: branch?.id,
      details: forms.asMap().entries.map((entry) {
        final lineNumber = entry.key + 1;
        final f = entry.value;

        return switch (f) {
          SaleOfferFormState e => DocumentLineRequest(
            lineNumber: lineNumber,
            itemType: e.itemType.value,
            itemId: e.product.id,
            quantity: e.qtyCount,
            unitId: e.selectedUnit.unitId,
            unitPrice: e.selectedPrice,
            subTotal: e.subTotal,
            netAmount: e.subTotal, // временно
            giftAmount: e.giftAmount,
            discount: e.discountAmount,
            vatAmount: e.vatAmount,
            exciseTaxAmount: e.exciseTaxAmount,
            exciseTaxTypeId: e.product.exciseTax?.id,
            vatTypeId: e.product.taxes?.id,
            roadTaxAmount: e.roadTaxAmount,
            colors: e.colors,
            sizes: e.sizes,
            description: e.comment,
            warehouseId: warehouse!.id,
            projectId: e.project?.id,
            responsibilityCenterId: e.respCenter?.id,
            responsiblePersonId: customer!.representative?.id,
            netWeight: 0,
            omvTaxAmount: 0,
            promotionAmount: 0,
            purchaseOfferId: null,
            purchaseRequestId: null,
            approvedUserId: null,
            closingReasonId: null,
            isClosed: false,
            isConfirmed: false,
            deliveryTypeId: null,
            deliveredQuantity: 0,
            deliveryDate: docDateTime!.toParce(),
            currencyId: customer!.currency.id,
            exchangeRate: 1,
          ),

          ServiceFormState e => DocumentLineRequest(
            lineNumber: lineNumber,
            itemType: e.itemType.value,
            itemId: e.serviceItem!.id,
            quantity: e.qtyCount,
            unitId: e.selectedUnit?.id,
            unitPrice: e.selectedPrice,
            subTotal: e.subTotal,
            netAmount: e.subTotal, // временно
            giftAmount: e.giftAmount,
            discount: e.discountAmount,
            description: e.comment,
            warehouseId: warehouse!.id,
            projectId: e.project?.id,
            responsibilityCenterId: e.respCenter?.id,
            responsiblePersonId: customer!.representative?.id,
            netWeight: 0,
            vatAmount: e.vatAmount,
            vatTypeId: e.serviceItem!.tax.id,
            omvTaxAmount: e.omvTaxAmount,
            omvTaxTypeId: customer!.omvTaxType?.id,
            promotionAmount: 0,
            purchaseOfferId: null,
            purchaseRequestId: null,
            approvedUserId: null,
            closingReasonId: null,
            isClosed: false,
            isConfirmed: false,
            deliveryTypeId: null,
            deliveredQuantity: 0,
            deliveryDate: docDateTime!.toParce(),
            currencyId: customer!.currency.id,
            exchangeRate: 1,
          ),

          ExpenseFormState e => DocumentLineRequest(
            lineNumber: lineNumber,
            itemType: e.itemType.value,
            itemId: e.expense!.id,
            quantity: e.qtyCount,
            unitId: e.selectedUnit!.id,
            unitPrice: e.selectedPrice,
            subTotal: e.subTotal,
            netAmount: e.subTotal, // временно
            giftAmount: e.giftAmount,
            discount: e.discountAmount,
            description: e.comment,
            warehouseId: warehouse!.id,
            projectId: e.project?.id,
            responsibilityCenterId: e.respCenter?.id,
            responsiblePersonId: customer!.representative?.id,
            netWeight: 0,
            vatAmount: e.vatAmount,
            vatTypeId: e.expense!.tax!.id,
            omvTaxAmount: e.omvTaxAmount,
            omvTaxTypeId: customer!.omvTaxType?.id,
            promotionAmount: 0,
            purchaseOfferId: null,
            purchaseRequestId: null,
            approvedUserId: null,
            closingReasonId: null,
            isClosed: false,
            isConfirmed: false,
            deliveryTypeId: null,
            deliveredQuantity: 0,
            deliveryDate: docDateTime!.toParce(),
            currencyId: customer!.currency.id,
            exchangeRate: 1,
          ),

          FixedAssetFormState e => DocumentLineRequest(
            lineNumber: lineNumber,
            itemType: e.itemType.value,
            itemId: e.fixedAsset!.id,
            quantity: e.qtyCount,
            unitId: e.selectedUnit!.id,
            unitPrice: e.selectedPrice,
            subTotal: e.subTotal,
            netAmount: e.subTotal, // временно
            giftAmount: e.giftAmount,
            discount: e.discountAmount,
            description: e.comment,
            warehouseId: warehouse!.id,
            projectId: e.project?.id,
            responsibilityCenterId: e.respCenter?.id,
            responsiblePersonId: customer!.representative?.id,
            netWeight: 0,
            vatAmount: e.vatAmount,
            vatTypeId: e.fixedAsset!.id, // временно не приходит
            omvTaxAmount: e.omvTaxAmount,
            omvTaxTypeId: customer!.omvTaxType?.id,
            promotionAmount: 0,
            purchaseOfferId: null,
            purchaseRequestId: null,
            approvedUserId: null,
            closingReasonId: null,
            isClosed: false,
            isConfirmed: false,
            deliveryTypeId: null,
            deliveredQuantity: 0,
            deliveryDate: docDateTime!.toParce(),
            currencyId: customer!.currency.id,
            exchangeRate: 1,
          ),

          // на всякий
          _ => throw StateError('Unsupported form type: ${f.runtimeType}'),
        };
      }).toList(),
    );
  }

  @override
  List<Object?> get props => [
    docSerial,
    externalDocNo,
    docDateTime,
    externalDocDateTime,
    branch,
    customer,
    warehouse,
    project,
    respCenter,
    forms,
  ];
}

@riverpod
class SaleOfferHeaderController extends _$SaleOfferHeaderController {
  @override
  SaleOfferHeaderState build() {
    return SaleOfferHeaderState.initial();
  }

  void setDocSerial(String? serial) {
    state = state.copyWith(docSerial: serial);
  }

  void setExternalDocNo(String? no) {
    state = state.copyWith(externalDocNo: Nullable<String>(no));
  }

  void setDocDateTime(DateTime? date) {
    state = state.copyWith(docDateTime: date);
  }

  void setExternalDocDateTime(DateTime? date) {
    state = state.copyWith(externalDocDateTime: Nullable<DateTime>(date));
  }

  void setBranch(StoreBranch? branch) {
    state = state.copyWith(branch: Nullable<StoreBranch>(branch));
  }

  void setCustomer(Customer? customer) {
    state = state.copyWith(
      customer: customer,
      branch: const Nullable<StoreBranch>(null),
    );
  }

  void setWarehouse(Warehouse? warehouse) {
    state = state.copyWith(
      warehouse: warehouse,
    );
  }

  void setProject(NameRef? project) {
    state = state.copyWith(
      project: Nullable<NameRef>(project),
    );
  }

  void setRespCenter(NameRef? respCenter) {
    state = state.copyWith(
      respCenter: Nullable<NameRef>(respCenter),
    );
  }

  void setForms(List<FormStateBase> forms) {
    state = state.copyWith(forms: forms);
  }

  void removeAt(int index) {
    final newForms = [...state.forms];
    newForms.removeAt(index);
    state = state.copyWith(forms: newForms);
  }

  void mergeStockForms(Iterable<ProductFormStateBase> newForms) {
    final allForms = List<FormStateBase>.from(state.forms);

    for (final newForm in newForms) {
      final index = allForms.indexWhere(
        (e) =>
            e is SaleOfferFormState &&
            e.sameExceptQuantity(newForm as SaleOfferFormState),
      );

      if (index != -1) {
        if (allForms[index] case SaleOfferFormState existing) {
          allForms[index] = existing.copyWith(
            qtyCount: existing.qtyCount + newForm.qtyCount,
            sizes: CountByItem.sumItems(existing.sizes, newForm.sizes),
            colors: CountByItem.sumItems(existing.colors, newForm.colors),
          );
        }
      } else {
        allForms.add(newForm);
      }
    }

    setForms(allForms);
  }

  void mergeServiceForm(ServiceFormState newForm) {
    final allForms = List<FormStateBase>.from(state.forms);

    final index = allForms.indexWhere(
      (e) => e is ServiceFormState && e.sameExceptQuantity(newForm),
    );

    if (index != -1) {
      if (allForms[index] case ServiceFormState existing) {
        allForms[index] = existing.copyWith(
          qtyCount: existing.qtyCount + newForm.qtyCount,
        );
      }
    } else {
      allForms.add(newForm);
    }

    setForms(allForms);
  }

  void mergeExpenseForm(ExpenseFormState newForm) {
    final allForms = List<FormStateBase>.from(state.forms);

    final index = allForms.indexWhere(
      (e) => e is ExpenseFormState && e.sameExceptQuantity(newForm),
    );

    if (index != -1) {
      if (allForms[index] case ExpenseFormState existing) {
        allForms[index] = existing.copyWith(
          qtyCount: existing.qtyCount + newForm.qtyCount,
        );
      }
    } else {
      allForms.add(newForm);
    }

    setForms(allForms);
  }

  void mergeFixedAssetForm(FixedAssetFormState newForm) {
    final allForms = List<FormStateBase>.from(state.forms);

    final index = allForms.indexWhere(
      (e) => e is FixedAssetFormState && e.sameExceptQuantity(newForm),
    );

    if (index != -1) {
      if (allForms[index] case FixedAssetFormState existing) {
        allForms[index] = existing.copyWith(
          qtyCount: existing.qtyCount + newForm.qtyCount,
        );
      }
    } else {
      allForms.add(newForm);
    }

    setForms(allForms);
  }

  void clear() {
    state = SaleOfferHeaderState.initial();
  }
}
