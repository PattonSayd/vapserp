import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaps_erp/core/extensions/date_time_extension.dart';

import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/services/api/helper_models/nullable.dart';
import 'package:vaps_erp/features/documents/models/count_by_item.dart';
import 'package:vaps_erp/features/documents/models/document_request.dart';
import 'package:vaps_erp/features/documents/models/header_state_base.dart';
import 'package:vaps_erp/features/stock_management/documents/inter_warehouse_shipping/presentation/provider/inter_warehouse_shipping_form_controller.dart';
import 'package:vaps_erp/features/warehouses/domain/warehouse.dart';

part 'inter_warehouse_shipping_header_controller.g.dart';

class InterWarehouseShippingHeaderState
    extends HeaderStateBase<InterWarehouseShippingFormState> {
  factory InterWarehouseShippingHeaderState.initial() =>
      InterWarehouseShippingHeaderState(
        docDateTime: DateTime.now(),
      );

  final Warehouse? toWarehouse;
  final Warehouse? shippingWarehouse;

  const InterWarehouseShippingHeaderState({
    super.docSerial,
    super.externalDocNo,
    super.docDateTime,
    super.externalDocDateTime,
    super.warehouse,
    this.toWarehouse,
    this.shippingWarehouse,
    super.project,
    super.respCenter,
    super.forms = const <InterWarehouseShippingFormState>[],
  });

  @override
  InterWarehouseShippingHeaderState copyWith({
    String? docSerial,
    Nullable<String>? externalDocNo,
    DateTime? docDateTime,
    Nullable<DateTime>? externalDocDateTime,
    Warehouse? warehouse,
    Warehouse? toWarehouse,
    Warehouse? shippingWarehouse,
    Nullable<NameRef>? project,
    Nullable<NameRef>? respCenter,
    List<InterWarehouseShippingFormState>? forms,
  }) {
    return InterWarehouseShippingHeaderState(
      docSerial: docSerial ?? this.docSerial,
      externalDocNo: externalDocNo != null
          ? externalDocNo.value
          : this.externalDocNo,
      docDateTime: docDateTime ?? this.docDateTime,
      externalDocDateTime: externalDocDateTime != null
          ? externalDocDateTime.value
          : this.externalDocDateTime,
      warehouse: warehouse ?? this.warehouse,
      toWarehouse: toWarehouse ?? this.toWarehouse,
      shippingWarehouse: shippingWarehouse ?? this.shippingWarehouse,
      project: project != null ? project.value : this.project,
      respCenter: respCenter != null ? respCenter.value : this.respCenter,
      forms: forms ?? this.forms,
    );
  }

  DocumentHeaderRequest createRequest() {
    return DocumentHeaderRequest.interWarehouseShipping(
      documentSerial: docSerial!,
      externalDocumentNumber: externalDocNo,
      documentDate: docDateTime!.toParce(),
      externalDocumentDate: externalDocDateTime?.toParce(),
      fromWarehouseId: warehouse!.id,
      toWarehouseId: toWarehouse!.id,
      shippingWarehouseId: shippingWarehouse!.id,
      details: forms.asMap().entries.map((entry) {
        final index = entry.key;
        final e = entry.value;

        return DocumentLineRequest.interWarehouseShipping(
          lineNumber: index + 1,
          productId: e.product.id,
          unitPrice: e.selectedPrice,
          quantity: e.qtyCount,
          subTotal: e.subTotal,
          netAmount: e.netAmount,
          stockUnitId: e.selectedUnit.id,
          isDelivered: false,
          lineDescription: e.comment,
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
    toWarehouse,
    shippingWarehouse,
    project,
    respCenter,
    forms,
  ];
}

@riverpod
class InterWarehouseShippingHeaderController
    extends _$InterWarehouseShippingHeaderController {
  @override
  InterWarehouseShippingHeaderState build() {
    return InterWarehouseShippingHeaderState.initial();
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

  void setToWarehouse(Warehouse? toWarehouse) {
    state = state.copyWith(
      toWarehouse: toWarehouse,
    );
  }

  void setShippingWarehouse(Warehouse? shippingWarehouse) {
    state = state.copyWith(
      shippingWarehouse: shippingWarehouse,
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

  void setForms(List<InterWarehouseShippingFormState> forms) {
    state = state.copyWith(forms: forms);
  }

  void removeAt(int index) {
    final newForms = [...state.forms];
    newForms.removeAt(index);
    state = state.copyWith(forms: newForms);
  }

  void mergeForms(Iterable<InterWarehouseShippingFormState> newForms) {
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
    state = InterWarehouseShippingHeaderState.initial();
  }

  void getFormsInBasket() {}
}
