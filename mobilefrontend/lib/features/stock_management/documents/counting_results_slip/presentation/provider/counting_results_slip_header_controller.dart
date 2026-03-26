import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaps_erp/core/extensions/date_time_extension.dart';

import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/services/api/helper_models/nullable.dart';
import 'package:vaps_erp/features/documents/models/count_by_item.dart';
import 'package:vaps_erp/features/documents/models/document_request.dart';
import 'package:vaps_erp/features/documents/models/header_state_base.dart';
import 'package:vaps_erp/features/stock_management/documents/counting_results_slip/presentation/provider/counting_results_slip_form_controller.dart';
import 'package:vaps_erp/features/warehouses/domain/warehouse.dart';
part 'counting_results_slip_header_controller.g.dart';

class CountingResultsSlipHeaderState
    extends HeaderStateBase<CountingResultsSlipFormState> {
  factory CountingResultsSlipHeaderState.initial() =>
      CountingResultsSlipHeaderState(
        docDateTime: DateTime.now(),
      );

  const CountingResultsSlipHeaderState({
    super.docSerial,
    super.externalDocNo,
    super.docDateTime,
    super.externalDocDateTime,
    super.warehouse,
    super.project,
    super.respCenter,
    super.forms = const <CountingResultsSlipFormState>[],
  });

  @override
  CountingResultsSlipHeaderState copyWith({
    String? docSerial,
    Nullable<String>? externalDocNo,
    DateTime? docDateTime,
    Nullable<DateTime>? externalDocDateTime,
    Warehouse? warehouse,
    Nullable<NameRef>? project,
    Nullable<NameRef>? respCenter,
    List<CountingResultsSlipFormState>? forms,
  }) {
    return CountingResultsSlipHeaderState(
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
    return DocumentHeaderRequest.basic(
      documentSerial: docSerial!,
      externalDocumentNumber: externalDocNo,
      documentDate: docDateTime!.toParce(),
      externalDocumentDate: externalDocDateTime?.toParce(),
      details: forms.asMap().entries.map((entry) {
        final index = entry.key;
        final e = entry.value;

        return DocumentLineRequest.warehouseEntry(
          lineNumber: index + 1,
          productId: e.product.id,
          unitPrice: e.selectedPrice,
          quantity: e.qtyCount,
          subTotal: e.subTotal,
          netAmount: e.netAmount,
          stockUnitId: e.selectedUnit.id,
          lineDescription: e.comment,
          toWarehouseId: warehouse!.id,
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
class CountingResultsSlipHeaderController
    extends _$CountingResultsSlipHeaderController {
  @override
  CountingResultsSlipHeaderState build() {
    return CountingResultsSlipHeaderState.initial();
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

  void setForms(List<CountingResultsSlipFormState> forms) {
    state = state.copyWith(forms: forms);
  }

  void removeAt(int index) {
    final newForms = [...state.forms];
    newForms.removeAt(index);
    state = state.copyWith(forms: newForms);
  }

  void mergeForms(Iterable<CountingResultsSlipFormState> newForms) {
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
    state = CountingResultsSlipHeaderState.initial();
  }

  void getFormsInBasket() {}
}
