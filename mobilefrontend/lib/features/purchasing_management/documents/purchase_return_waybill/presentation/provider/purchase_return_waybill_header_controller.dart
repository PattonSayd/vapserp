import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaps_erp/core/extensions/date_time_extension.dart';
import 'package:vaps_erp/core/mixins/customer_mixin.dart';

import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/services/api/helper_models/nullable.dart';
import 'package:vaps_erp/features/documents/customer/domain/customer.dart';
import 'package:vaps_erp/features/documents/models/count_by_item.dart';
import 'package:vaps_erp/features/documents/models/document_request.dart';
import 'package:vaps_erp/features/documents/models/header_state_base.dart';
import 'package:vaps_erp/features/purchasing_management/documents/purchase_return_waybill/presentation/provider/purchase_return_waybill_form_controller.dart';
import 'package:vaps_erp/features/sale_management/documents/sale_waybill/presentation/sale_waybill_main_screen.dart';
import 'package:vaps_erp/features/documents/store_branch/domain/store_branch.dart';
import 'package:vaps_erp/features/warehouses/domain/warehouse.dart';

part 'purchase_return_waybill_header_controller.g.dart';

class PurchaseReturnWaybillHeaderState
    extends HeaderStateBase<PurchaseReturnWaybillFormState>
    with CustomerMixin {
  final StockTransferType transactionType;

  @override
  final Customer? customer;

  @override
  final StoreBranch? branch;

  factory PurchaseReturnWaybillHeaderState.initial() =>
      PurchaseReturnWaybillHeaderState(
        transactionType: StockTransferType.wholesale,
        docDateTime: DateTime.now(),
      );

  const PurchaseReturnWaybillHeaderState({
    required this.transactionType,
    super.docSerial,
    super.externalDocNo,
    super.docDateTime,
    super.externalDocDateTime,
    this.branch,
    this.customer,
    super.warehouse,
    super.project,
    super.respCenter,
    super.forms = const <PurchaseReturnWaybillFormState>[],
  });

  @override
  PurchaseReturnWaybillHeaderState copyWith({
    StockTransferType? transactionType,
    String? docSerial,
    Nullable<String>? externalDocNo,
    DateTime? docDateTime,
    Nullable<DateTime>? externalDocDateTime,
    Nullable<StoreBranch>? branch,
    Customer? customer,
    Warehouse? warehouse,
    Nullable<NameRef>? project,
    Nullable<NameRef>? respCenter,
    List<PurchaseReturnWaybillFormState>? forms,
  }) {
    return PurchaseReturnWaybillHeaderState(
      transactionType: transactionType ?? this.transactionType,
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
    return DocumentHeaderRequest.saleWaybill(
      stockTransactionType: transactionType.value,
      documentSerial: docSerial!,
      externalDocumentNumber: externalDocNo,
      documentDate: docDateTime!.toParce(),
      externalDocumentDate: externalDocDateTime?.toParce(),
      accountId: customer!.id,
      currencyId: customer!.currency.id,
      branchId: branch?.id,
      exchangeRate: 1, // временно
      details: forms.asMap().entries.map((entry) {
        final index = entry.key;
        final e = entry.value;

        return DocumentLineRequest.waybillFromWarehouse(
          lineNumber: index + 1,
          productId: e.product.id,
          unitPrice: e.selectedPrice,
          quantity: e.qtyCount,
          subTotal: e.subTotal,
          netAmount: e.subTotal, // временно ставим subTotal
          giftAmount: e.giftAmount,
          discountAmount: e.discountAmount,
          promotionAmount: 0,
          vatAmount: e.vatAmount,
          stockUnitId: e.selectedUnit.id,
          lineDescription: e.comment,
          fromWarehouseId: warehouse!.id,
          projectId: e.project?.id,
          responsibilityCenterId: e.respCenter?.id,
          colors: e.colors,
          sizes: e.sizes,
          priceTypeId: customer!.priceType!.id,
          exciseTaxAmount: e.exciseTaxAmount,
          exciseTaxTypeId: e.product.exciseTax?.id,
          netWeight: 0,
          omvTaxAmount: 0,
          salesPersonId: customer!.representative?.id,
          vatTypeId: e.product.taxes?.id,
          roadTaxAmount: e.roadTaxAmount,
          serialNumbers: e.serialNumbers,
        );
      }).toList(),
    );
  }

  @override
  List<Object?> get props => [
    transactionType,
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
class PurchaseReturnWaybillHeaderController
    extends _$PurchaseReturnWaybillHeaderController {
  @override
  PurchaseReturnWaybillHeaderState build() {
    return PurchaseReturnWaybillHeaderState.initial();
  }

  void setTransactionType(StockTransferType? type) {
    state = state.copyWith(transactionType: type);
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

  void setForms(List<PurchaseReturnWaybillFormState> forms) {
    state = state.copyWith(forms: forms);
  }

  void removeAt(int index) {
    final newForms = [...state.forms];
    newForms.removeAt(index);
    state = state.copyWith(forms: newForms);
  }

  void mergeForms(Iterable<PurchaseReturnWaybillFormState> newForms) {
    final forms = [...state.forms];

    for (final newForm in newForms) {
      final index = forms.indexWhere((e) => e.sameExceptQuantity(newForm));

      if (index > -1) {
        final existing = forms[index];

        forms[index] = existing.copyWith(
          qtyCount: existing.qtyCount + newForm.qtyCount,
          sizes: CountByItem.sumItems(existing.sizes, newForm.sizes),
          colors: CountByItem.sumItems(existing.colors, newForm.colors),
        );
      } else {
        forms.add(newForm);
      }
    }

    setForms(forms);
  }

  void clear() {
    state = PurchaseReturnWaybillHeaderState.initial();
  }

  void getFormsInBasket() {}
}
