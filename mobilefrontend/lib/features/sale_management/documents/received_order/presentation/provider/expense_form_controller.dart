import 'package:equatable/equatable.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/mixins/discount_mixin.dart';
import 'package:vaps_erp/features/documents/customer/domain/customer.dart';
import 'package:vaps_erp/features/documents/expenses/domain/expenses_vm.dart';
import 'package:vaps_erp/features/documents/models/document_item_type.dart';

import 'package:vaps_erp/features/documents/models/form_state_base.dart';
import 'package:vaps_erp/features/sale_management/documents/sale_waybill/presentation/sale_waybill_form_screen.dart';
import 'package:vaps_erp/features/warehouses/domain/warehouse.dart';
part 'expense_form_controller.g.dart';

class ExpenseFormState extends FormStateBase
    with EquatableMixin, DiscountMixin {
  const ExpenseFormState({
    this.expense,
    this.selectedUnit,
    super.qtyCount,
    super.selectedPrice,
    super.addedQty,
    super.comment,
    required super.warehouse,
    super.project,
    super.respCenter,
    this.promotionAmount = 0,
    this.discountType = StockDiscountType.amount,
    this.discountValue = 0,
    this.customer,
  });

  @override
  final num discountValue;
  @override
  final StockDiscountType discountType;
  final num promotionAmount;
  final ExpensesVm? expense;
  final Customer? customer;
  final NameRefDto? selectedUnit;

  num get omvTaxAmount {
    final vatRate = customer?.omvTaxType?.taxValue ?? 0;
    return amountAfterDiscount * (vatRate / 100);
  }

  num get vatAmount {
    final vatRate = 0; // expense?.tax?.taxValue ?? 0;
    return amountAfterDiscount * (vatRate / 100);
  }

  num get totalTaxAmount => vatAmount + omvTaxAmount;

  DocumentItemType get itemType => DocumentItemType.expense;

  @override
  num get netAmount => amountAfterDiscount + vatAmount + omvTaxAmount;

  bool sameExceptQuantity(ExpenseFormState a) {
    return a.expense?.id == expense?.id &&
        a.selectedUnit?.id == selectedUnit?.id &&
        a.selectedPrice == selectedPrice &&
        a.comment == comment &&
        a.promotionAmount == promotionAmount &&
        a.discountValue == discountValue;
  }

  @override
  List<Object?> get props => [
    expense,
    selectedUnit,
    qtyCount,
    selectedPrice,
    addedQty,
    comment,
    warehouse,
    project,
    respCenter,
    promotionAmount,
    discountType,
    discountValue,
    customer,
  ];

  ExpenseFormState copyWith({
    ExpensesVm? expense,
    NameRefDto? selectedUnit,
    num? qtyCount,
    num? selectedPrice,
    num? addedQty,
    String? comment,
    Warehouse? warehouse,
    NameRef? project,
    NameRef? respCenter,
    num? promotionAmount,
    StockDiscountType? discountType,
    num? discountValue,
    Customer? customer,
  }) {
    return ExpenseFormState(
      expense: expense ?? this.expense,
      selectedUnit: selectedUnit ?? this.selectedUnit,
      qtyCount: qtyCount ?? this.qtyCount,
      selectedPrice: selectedPrice ?? this.selectedPrice,
      addedQty: addedQty ?? this.addedQty,
      comment: comment ?? this.comment,
      warehouse: warehouse ?? this.warehouse,
      project: project ?? this.project,
      respCenter: respCenter ?? this.respCenter,
      promotionAmount: promotionAmount ?? this.promotionAmount,
      discountType: discountType ?? this.discountType,
      discountValue: discountValue ?? this.discountValue,
      customer: customer ?? this.customer,
    );
  }
}

@riverpod
class ExpenseFormController extends _$ExpenseFormController {
  final ExpenseFormState _initValue;

  ExpenseFormController({
    ExpenseFormState? initValue,
  }) : assert(initValue != null, 'initialState cannot be null'),
       _initValue = initValue!;

  @override
  ExpenseFormState build() => _initValue;

  void setExpense(ExpensesVm? item) {
    state = state.copyWith(
      expense: item,
      selectedUnit: item?.unit,
      qtyCount: 0,
      selectedPrice: 0, // придет price пока нет - item.price
    );
  }

  void setQuantity(num value) {
    state = state.copyWith(qtyCount: value);
  }

  void setPrice(num value) {
    state = state.copyWith(selectedPrice: value);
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

  void setDiscountType(StockDiscountType? type) {
    state = state.copyWith(discountType: type);
  }

  void setDiscountValue(num value) {
    state = state.copyWith(discountValue: value);
  }
}
