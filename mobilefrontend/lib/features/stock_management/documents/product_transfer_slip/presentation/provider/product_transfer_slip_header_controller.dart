import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaps_erp/core/extensions/date_time_extension.dart';

import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/services/api/helper_models/nullable.dart';
import 'package:vaps_erp/features/documents/models/count_by_item.dart';
import 'package:vaps_erp/features/documents/models/document_request.dart';
import 'package:vaps_erp/features/documents/models/header_state_base.dart';
import 'package:vaps_erp/features/stock_management/documents/product_transfer_slip/presentation/product_transfer_slip_form_screen.dart';
import 'package:vaps_erp/features/stock_management/documents/product_transfer_slip/presentation/provider/product_transfer_slip_form_controller.dart';
import 'package:vaps_erp/features/warehouses/domain/warehouse.dart';

part 'product_transfer_slip_header_controller.g.dart';

class ProductTransferSlipHeaderState
    extends HeaderStateBase<ProductTransferSlipFormState> {
  factory ProductTransferSlipHeaderState.initial() =>
      ProductTransferSlipHeaderState(
        docDateTime: DateTime.now(),
      );

  const ProductTransferSlipHeaderState({
    super.docSerial,
    super.externalDocNo,
    super.docDateTime,
    super.externalDocDateTime,
    super.warehouse,
    super.project,
    super.respCenter,
    super.forms = const <ProductTransferSlipFormState>[],
  });

  @override
  ProductTransferSlipHeaderState copyWith({
    String? docSerial,
    Nullable<String>? externalDocNo,
    DateTime? docDateTime,
    Nullable<DateTime>? externalDocDateTime,
    Warehouse? warehouse,
    Nullable<NameRef>? project,
    Nullable<NameRef>? respCenter,
    List<ProductTransferSlipFormState>? forms,
  }) {
    return ProductTransferSlipHeaderState(
      docSerial: docSerial ?? this.docSerial,
      externalDocNo: externalDocNo != null
          ? externalDocNo.value
          : this.externalDocNo,
      docDateTime: docDateTime ?? this.docDateTime,
      externalDocDateTime: externalDocDateTime != null
          ? externalDocDateTime.value
          : this.externalDocDateTime,
      warehouse: warehouse ?? this.warehouse,
      project: project != null ? project.value : this.project,
      respCenter: respCenter != null ? respCenter.value : this.respCenter,
      forms: forms ?? this.forms,
    );
  }

  DocumentHeaderRequest createRequest() {
    final inboundForm = forms.firstWhere(
      (f) => f.movementType == StockMovementType.inbound,
    );

    final totalOutboundSubTotal = forms
        .where((f) => f.movementType == StockMovementType.outbound)
        .fold<num>(0, (sum, f) => sum + f.subTotal);

    final num inboundPrice = totalOutboundSubTotal / inboundForm.qtyCount;

    return DocumentHeaderRequest.basicWithWarehouse(
      documentSerial: docSerial!,
      externalDocumentNumber: externalDocNo,
      documentDate: docDateTime!.toParce(),
      externalDocumentDate: externalDocDateTime?.toParce(),
      warehouseId: warehouse!.id,
      details: forms.asMap().entries.map((entry) {
        final index = entry.key;
        final e = entry.value;
        final bool isInbound = e.movementType == StockMovementType.inbound;

        return DocumentLineRequest.productTransferSlip(
          lineNumber: index + 1,
          productId: e.product.id,
          unitPrice: isInbound ? inboundPrice : e.selectedPrice,
          quantity: e.qtyCount,
          subTotal: isInbound ? totalOutboundSubTotal : e.subTotal,
          netAmount: isInbound ? totalOutboundSubTotal : e.netAmount,
          stockUnitId: e.selectedUnit.id,
          lineDescription: e.comment,
          stockMovementType: e.movementType.value,
          projectId: e.project?.id,
          responsibilityCenterId: e.respCenter?.id,
          colors: e.colors,
          sizes: e.sizes,
          serialNumbers: e.serialNumbers,
        );
      }).toList(),
    );
  }

  @override
  List<Object?> get props => [
    docSerial,
    externalDocNo,
    docDateTime,
    externalDocDateTime,
    warehouse,
    project,
    respCenter,
    forms,
  ];
}

@riverpod
class ProductTransferSlipHeaderController
    extends _$ProductTransferSlipHeaderController {
  @override
  ProductTransferSlipHeaderState build() {
    return ProductTransferSlipHeaderState.initial();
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

  void setFormWarehouse(Warehouse? fromWarehouse) {
    state = state.copyWith(
      warehouse: fromWarehouse,
    );
  }

  void setWarehouse(Warehouse? warehouse) {
    state = state.copyWith(
      warehouse: warehouse,
    );
  }

  void setRespCenter(NameRef? respCenter) {
    state = state.copyWith(
      respCenter: Nullable<NameRef>(respCenter),
    );
  }

  void setProject(NameRef? project) {
    state = state.copyWith(
      project: Nullable<NameRef>(project),
    );
  }

  void setForms(List<ProductTransferSlipFormState> forms) {
    state = state.copyWith(forms: forms);
  }

  void removeAt(int index) {
    final newForms = [...state.forms];
    newForms.removeAt(index);
    state = state.copyWith(forms: newForms);
  }

  void mergeForms(Iterable<ProductTransferSlipFormState> newForms) {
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
    state = ProductTransferSlipHeaderState.initial();
  }

  void getFormsInBasket() {}
}
