import 'package:equatable/equatable.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/features/documents/fixed_asset/domain/fixed_asset_vm.dart';
import 'package:vaps_erp/features/documents/models/document_item_type.dart';

import 'package:vaps_erp/features/documents/models/form_state_base.dart';
import 'package:vaps_erp/features/warehouses/domain/warehouse.dart';
part 'fixed_asset_base_form_controller.g.dart';

class FixedAssetBaseFormState extends FormStateBase with EquatableMixin {
  const FixedAssetBaseFormState({
    this.fixedAsset,
    this.selectedUnit,
    super.qtyCount,
    super.addedQty,
    super.comment,
    required super.warehouse,
    super.project,
    super.respCenter,
  });

  final FixedAssetVm? fixedAsset;
  final NameRefDto? selectedUnit;

  DocumentItemType get itemType => DocumentItemType.fixedAsset;

  @override
  num get netAmount => 0;

  bool sameExceptQuantity(FixedAssetBaseFormState a) {
    return a.fixedAsset?.id == fixedAsset?.id &&
        a.selectedUnit?.id == selectedUnit?.id &&
        a.selectedPrice == selectedPrice &&
        a.comment == comment;
  }

  @override
  List<Object?> get props => [
    fixedAsset,
    selectedUnit,
    qtyCount,
    selectedPrice,
    addedQty,
    comment,
    warehouse,
    project,
    respCenter,
  ];

  FixedAssetBaseFormState copyWith({
    FixedAssetVm? fixedAsset,
    NameRefDto? selectedUnit,
    num? qtyCount,
    num? addedQty,
    String? comment,
    Warehouse? warehouse,
    NameRef? project,
    NameRef? respCenter,
  }) {
    return FixedAssetBaseFormState(
      fixedAsset: fixedAsset ?? this.fixedAsset,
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
class FixedAssetBaseFormController extends _$FixedAssetBaseFormController {
  final FixedAssetBaseFormState _initValue;

  FixedAssetBaseFormController({
    FixedAssetBaseFormState? initValue,
  }) : assert(initValue != null, 'initialState cannot be null'),
       _initValue = initValue!;

  @override
  FixedAssetBaseFormState build() => _initValue;

  void setFixedAsset(FixedAssetVm? item) {
    state = state.copyWith(
      fixedAsset: item,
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
