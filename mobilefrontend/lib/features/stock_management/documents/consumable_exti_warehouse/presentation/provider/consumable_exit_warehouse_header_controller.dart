import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaps_erp/core/extensions/date_time_extension.dart';

import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/services/api/helper_models/nullable.dart';
import 'package:vaps_erp/features/documents/expenses/domain/expenses_vm.dart';
import 'package:vaps_erp/features/documents/models/count_by_item.dart';
import 'package:vaps_erp/features/documents/models/document_request.dart';
import 'package:vaps_erp/features/documents/models/header_state_base.dart';
import 'package:vaps_erp/features/stock_management/documents/consumable_exti_warehouse/presentation/provider/consumable_exit_warehouse_form_controller.dart';
import 'package:vaps_erp/features/warehouses/domain/warehouse.dart';

part 'consumable_exit_warehouse_header_controller.g.dart';

class ConsumableExitWarehouseHeaderState
    extends HeaderStateBase<ConsumableExitWarehouseFormState> {
  final ExpensesVm? expenses;

  factory ConsumableExitWarehouseHeaderState.initial() =>
      ConsumableExitWarehouseHeaderState(
        docDateTime: DateTime.now(),
      );

  const ConsumableExitWarehouseHeaderState({
    super.docSerial,
    super.externalDocNo,
    super.docDateTime,
    super.externalDocDateTime,
    super.warehouse,
    super.project,
    super.respCenter,
    this.expenses,
    super.forms = const <ConsumableExitWarehouseFormState>[],
  });

  @override
  ConsumableExitWarehouseHeaderState copyWith({
    String? docSerial,
    Nullable<String>? externalDocNo,
    DateTime? docDateTime,
    Nullable<DateTime>? externalDocDateTime,
    Warehouse? warehouse,
    Nullable<NameRef>? project,
    Nullable<NameRef>? respCenter,
    ExpensesVm? expenses,
    List<ConsumableExitWarehouseFormState>? forms,
  }) {
    return ConsumableExitWarehouseHeaderState(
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
      expenses: expenses ?? this.expenses,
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

        return DocumentLineRequest.countExitWarehouse(
          lineNumber: index + 1,
          productId: e.product.id,
          unitPrice: e.selectedPrice,
          quantity: e.qtyCount,
          subTotal: e.subTotal,
          netAmount: e.netAmount,
          netWeight: 0,
          stockUnitId: e.selectedUnit.id,
          lineDescription: e.comment,
          fromWarehouseId: warehouse!.id,
          expenseId: e.expenses.id,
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
    expenses,
    forms,
  ];
}

@riverpod
class ConsumableExitWarehouseHeaderController
    extends _$ConsumableExitWarehouseHeaderController {
  @override
  ConsumableExitWarehouseHeaderState build() {
    return ConsumableExitWarehouseHeaderState.initial();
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

  void setExpenses(ExpensesVm? expenses) {
    state = state.copyWith(expenses: expenses);
  }

  void setForms(List<ConsumableExitWarehouseFormState> forms) {
    state = state.copyWith(forms: forms);
  }

  void removeAt(int index) {
    final newForms = [...state.forms];
    newForms.removeAt(index);
    state = state.copyWith(forms: newForms);
  }

  void mergeForms(Iterable<ConsumableExitWarehouseFormState> newForms) {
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
    state = ConsumableExitWarehouseHeaderState.initial();
  }

  void getFormsInBasket() {}
}
