import 'package:equatable/equatable.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/features/documents/expenses/domain/expenses_vm.dart';
import 'package:vaps_erp/features/documents/models/document_item_type.dart';

import 'package:vaps_erp/features/documents/models/form_state_base.dart';
import 'package:vaps_erp/features/warehouses/domain/warehouse.dart';
part 'expense_base_form_controller.g.dart';

class ExpenseBaseFormState extends FormStateBase with EquatableMixin {
  const ExpenseBaseFormState({
    this.expense,
    this.selectedUnit,
    super.qtyCount,
    super.addedQty,
    super.comment,
    required super.warehouse,
    super.project,
    super.respCenter,
  });

  final ExpensesVm? expense;
  final NameRefDto? selectedUnit;

  DocumentItemType get itemType => DocumentItemType.expense;

  @override
  num get netAmount => 0;

  bool sameExceptQuantity(ExpenseBaseFormState a) {
    return a.expense?.id == expense?.id &&
        a.selectedUnit?.id == selectedUnit?.id &&
        a.selectedPrice == selectedPrice &&
        a.comment == comment;
  }

  @override
  List<Object?> get props => [
    expense,
    selectedUnit,
    selectedPrice,
    qtyCount,
    addedQty,
    comment,
    warehouse,
    project,
    respCenter,
  ];

  ExpenseBaseFormState copyWith({
    ExpensesVm? expense,
    NameRefDto? selectedUnit,
    num? qtyCount,
    num? addedQty,
    String? comment,
    Warehouse? warehouse,
    NameRef? project,
    NameRef? respCenter,
  }) {
    return ExpenseBaseFormState(
      expense: expense ?? this.expense,
      selectedUnit: selectedUnit ?? this.selectedUnit,
      qtyCount: qtyCount ?? this.qtyCount,
      addedQty: addedQty ?? this.addedQty,
      comment: comment ?? this.comment,
      warehouse: warehouse ?? this.warehouse,
      project: project ?? this.project,
      respCenter: respCenter ?? this.respCenter,
    );
  }
}

@riverpod
class ExpenseBaseFormController extends _$ExpenseBaseFormController {
  final ExpenseBaseFormState _initValue;

  ExpenseBaseFormController({
    ExpenseBaseFormState? initValue,
  }) : assert(initValue != null, 'initialState cannot be null'),
       _initValue = initValue!;

  @override
  ExpenseBaseFormState build() => _initValue;

  void setExpense(ExpensesVm? item) {
    state = state.copyWith(
      expense: item,
      selectedUnit: item?.unit,
      qtyCount: 0,
    );
  }

  void setQuantity(num value) {
    state = state.copyWith(qtyCount: value);
  }

  void setComment(String value) {
    state = state.copyWith(comment: value.isEmpty ? null : value);
  }

  void setProject(NameRef? project) {
    state = state.copyWith(project: project);
  }

  void setRespCenter(NameRef? center) {
    state = state.copyWith(respCenter: center);
  }
}
