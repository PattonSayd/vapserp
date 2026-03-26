import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaps_erp/core/extensions/date_time_extension.dart';

import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/services/api/helper_models/nullable.dart';
import 'package:vaps_erp/features/documents/models/count_by_item.dart';
import 'package:vaps_erp/features/documents/models/document_request.dart';
import 'package:vaps_erp/features/documents/models/header_state_base.dart';
import 'package:vaps_erp/features/stock_management/documents/inter_warehouse_order/presentation/provider/inter_warehouse_order_form_controller.dart';
import 'package:vaps_erp/features/warehouses/domain/warehouse.dart';

part 'inter_warehouse_order_header_controller.g.dart';

class InterWarehouseOrderHeaderState
    extends HeaderStateBase<InterWarehouseOrderFormState> {
  factory InterWarehouseOrderHeaderState.initial() =>
      InterWarehouseOrderHeaderState(
        docDateTime: DateTime.now(),
      );

  final Warehouse? toWarehouse;

  const InterWarehouseOrderHeaderState({
    super.docSerial,
    super.externalDocNo,
    super.docDateTime,
    super.externalDocDateTime,
    super.warehouse,
    this.toWarehouse,
    super.project,
    super.respCenter,
    super.forms = const <InterWarehouseOrderFormState>[],
  });

  @override
  InterWarehouseOrderHeaderState copyWith({
    String? docSerial,
    Nullable<String>? externalDocNo,
    DateTime? docDateTime,
    Nullable<DateTime>? externalDocDateTime,
    Warehouse? warehouse,
    Warehouse? toWarehouse,
    Nullable<NameRef>? project,
    Nullable<NameRef>? respCenter,
    List<InterWarehouseOrderFormState>? forms,
  }) {
    return InterWarehouseOrderHeaderState(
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
      project: project != null ? project.value : this.project,
      respCenter: respCenter != null ? respCenter.value : this.respCenter,
      forms: forms ?? this.forms,
    );
  }

  DocumentHeaderRequest createRequest() {
    /// [inter-warehouse order] - заголовок идентичен с [inter-warehouse transfer]
    /// поэтому используется тот же метод создания запроса
    return DocumentHeaderRequest.interWarehouseTransfer(
      documentSerial: docSerial!,
      externalDocumentNumber: externalDocNo,
      documentDate: docDateTime!.toParce(),
      externalDocumentDate: externalDocDateTime?.toParce(),
      fromWarehouseId: warehouse!.id,
      toWarehouseId: toWarehouse!.id,
      details: forms.asMap().entries.map((entry) {
        final index = entry.key;
        final e = entry.value;

        return DocumentLineRequest.interWarehouseOrder(
          lineNumber: index + 1,
          productId: e.product.id,
          unitPrice: e.selectedPrice,
          quantity: e.qtyCount,
          netAmount: e.netAmount,
          stockUnitId: e.selectedUnit.id,
          lineDescription: e.comment,
          projectId: e.project?.id,
          responsibilityCenterId: e.respCenter?.id,
          deliveredQuantity: 0,
          isClosed: false,
          colors: e.colors,
          sizes: e.sizes,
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
    project,
    respCenter,
    forms,
  ];
}

@riverpod
class InterWarehouseOrderHeaderController
    extends _$InterWarehouseOrderHeaderController {
  @override
  InterWarehouseOrderHeaderState build() {
    return InterWarehouseOrderHeaderState.initial();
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

  void setForms(List<InterWarehouseOrderFormState> forms) {
    state = state.copyWith(forms: forms);
  }

  void removeAt(int index) {
    final newForms = [...state.forms];
    newForms.removeAt(index);
    state = state.copyWith(forms: newForms);
  }

  void mergeForms(Iterable<InterWarehouseOrderFormState> newForms) {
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
    state = InterWarehouseOrderHeaderState.initial();
  }

  void getFormsInBasket() {}
}
