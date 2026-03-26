import 'package:equatable/equatable.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/features/documents/models/document_item_type.dart';

import 'package:vaps_erp/features/documents/models/form_state_base.dart';
import 'package:vaps_erp/features/documents/service_item/domain/service_item_vm.dart';
import 'package:vaps_erp/features/warehouses/domain/warehouse.dart';
part 'service_base_form_controller.g.dart';

class ServiceBaseFormState extends FormStateBase with EquatableMixin {
  const ServiceBaseFormState({
    this.serviceItem,
    this.selectedUnit,
    super.qtyCount,
    super.addedQty,
    super.comment,
    required super.warehouse,
    super.project,
    super.respCenter,
  });

  final ServiceItemVm? serviceItem;
  final NameRefDto? selectedUnit;

  DocumentItemType get itemType => DocumentItemType.service;

  @override
  num get netAmount => 0;

  bool sameExceptQuantity(ServiceBaseFormState a) {
    return a.serviceItem?.id == serviceItem?.id &&
        a.selectedUnit?.id == selectedUnit?.id &&
        a.selectedPrice == selectedPrice &&
        a.comment == comment;
  }

  @override
  List<Object?> get props => [
    serviceItem,
    selectedUnit,
    qtyCount,
    selectedPrice,
    addedQty,
    comment,
    warehouse,
    project,
    respCenter,
  ];

  ServiceBaseFormState copyWith({
    ServiceItemVm? serviceItem,
    NameRefDto? selectedUnit,
    num? qtyCount,
    num? addedQty,
    String? comment,
    Warehouse? warehouse,
    NameRef? project,
    NameRef? respCenter,
  }) {
    return ServiceBaseFormState(
      serviceItem: serviceItem ?? this.serviceItem,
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
class ServiceBaseFormController extends _$ServiceBaseFormController {
  final ServiceBaseFormState _initValue;

  ServiceBaseFormController({
    ServiceBaseFormState? initValue,
  }) : assert(initValue != null, 'initialState cannot be null'),
       _initValue = initValue!;

  @override
  ServiceBaseFormState build() => _initValue;

  void setServiceItem(ServiceItemVm? item) {
    state = state.copyWith(
      serviceItem: item,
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
