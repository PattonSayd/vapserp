import 'package:equatable/equatable.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaps_erp/core/mixins/min_max_level_mixin.dart';

import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/services/api/helper_models/nullable.dart';
import 'package:vaps_erp/features/documents/batch_number/domain/batch_number.dart';
import 'package:vaps_erp/features/documents/expenses/domain/expenses_vm.dart';
import 'package:vaps_erp/features/documents/models/count_by_item.dart';
import 'package:vaps_erp/features/documents/models/form_state_base.dart';
import 'package:vaps_erp/features/products/domain/entities/product.dart';
import 'package:vaps_erp/features/products/domain/entities/product_unit_card.dart';
import 'package:vaps_erp/features/warehouses/domain/warehouse.dart';

part 'count_entry_warehouse_form_controller.g.dart';

class CountEntryWarehouseFormState extends ProductFormStateBase
    with EquatableMixin, MaxLevelMixin {
  final ExpensesVm expenses;

  const CountEntryWarehouseFormState({
    required super.product,
    required super.selectedUnit,
    super.qtyCount,
    super.selectedPrice,
    super.addedQty,
    super.comment,
    required super.warehouse,
    super.project,
    super.respCenter,
    super.batch,
    super.sizes,
    super.colors,
    super.serialNumbers,
    required this.expenses,
  });

  @override
  num get netAmount => subTotal;

  bool sameExceptQuantity(CountEntryWarehouseFormState a) {
    return a.product.id == product.id &&
        a.selectedUnit.id == selectedUnit.id &&
        a.selectedPrice == selectedPrice &&
        a.comment == comment &&
        a.batch?.id == batch?.id;
  }

  @override
  List<Object?> get props => [
    product,
    selectedUnit,
    qtyCount,
    selectedPrice,
    addedQty,
    comment,
    warehouse,
    project,
    respCenter,
    batch,
    sizes,
    colors,
    serialNumbers,
    expenses,
  ];

  @override
  CountEntryWarehouseFormState copyWith({
    Product? product,
    ProductUnitCard? selectedUnit,
    num? qtyCount,
    num? selectedPrice,
    num? addedQty,
    String? comment,
    Warehouse? warehouse,
    NameRef? project,
    NameRef? respCenter,
    Nullable<BatchNumber>? batch,
    Nullable<List<CountByItem>>? sizes,
    Nullable<List<CountByItem>>? colors,
    Nullable<List<String>>? serialNumbers,
    ExpensesVm? expenses,
  }) {
    return CountEntryWarehouseFormState(
      product: product ?? this.product,
      selectedUnit: selectedUnit ?? this.selectedUnit,
      qtyCount: qtyCount ?? this.qtyCount,
      selectedPrice: selectedPrice ?? this.selectedPrice,
      addedQty: addedQty ?? this.addedQty,
      comment: comment ?? this.comment,
      warehouse: warehouse ?? this.warehouse,
      project: project ?? this.project,
      respCenter: respCenter ?? this.respCenter,
      batch: batch != null ? batch.value : this.batch,
      sizes: sizes != null ? sizes.value : this.sizes,
      colors: colors != null ? colors.value : this.colors,
      serialNumbers: serialNumbers != null
          ? serialNumbers.value
          : this.serialNumbers,
      expenses: expenses ?? this.expenses,
    );
  }
}

@riverpod
class CountEntryWarehouseFormController
    extends _$CountEntryWarehouseFormController {
  final CountEntryWarehouseFormState _initValue;

  CountEntryWarehouseFormController({CountEntryWarehouseFormState? initValue})
    : assert(initValue != null, 'initialState cannot be null'),
      _initValue = initValue!;

  @override
  CountEntryWarehouseFormState build() => _initValue;

  void setQuantity(num value) {
    state = state.copyWith(qtyCount: value);
  }

  void setPrice(num value) {
    state = state.copyWith(selectedPrice: value);
  }

  void setBatch(BatchNumber? batch) {
    state = state.copyWith(batch: Nullable<BatchNumber>(batch));
  }

  void setComment(String value) {
    state = state.copyWith(comment: value.isEmpty ? null : value);
  }

  void setWarehouse(Warehouse? warehouse) {
    state = state.copyWith(warehouse: warehouse);
  }

  void setProject(NameRef? project) {
    state = state.copyWith(project: project);
  }

  void setRespCenter(NameRef? center) {
    state = state.copyWith(respCenter: center);
  }

  void setSize(List<CountByItem>? size) {
    state = state.copyWith(
      qtyCount: size?.fold<num>(0, (prev, element) => prev + element.count),
      sizes: Nullable<List<CountByItem>>(size),
    );
  }

  void setColor(List<CountByItem> color) {
    state = state.copyWith(
      qtyCount: color.fold<num>(0, (prev, element) => prev + element.count),
      colors: Nullable<List<CountByItem>>(color),
    );
  }

  /// IMPORTANT:
  /// `colorAndSize` list must keep order:
  /// - [0]/[first]  -> Color
  /// - [last]       -> Size
  /// So we map color from `first`, and size from `last`.
  void setColorAndSize(List<CountByItem>? colorAndSize) {
    state = state.copyWith(
      qtyCount: colorAndSize?.first.count,
      colors: Nullable<List<CountByItem>>([?colorAndSize?.first]),
      sizes: Nullable<List<CountByItem>>([?colorAndSize?.last]),
    );
  }

  void setSerials(List<String>? serials) {
    state = state.copyWith(serialNumbers: Nullable<List<String>>(serials));
  }

  void setUnit(ProductUnitCard? unit) {
    state = state.copyWith(
      selectedUnit: unit,
      qtyCount: 0,
      selectedPrice: unit?.unitPrice,
      sizes: const Nullable<List<CountByItem>>(null),
      colors: const Nullable<List<CountByItem>>(null),
    );
  }
}
