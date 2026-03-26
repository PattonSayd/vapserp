import 'package:equatable/equatable.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaps_erp/core/extensions/date_time_extension.dart';

import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/services/api/helper_models/nullable.dart';
import 'package:vaps_erp/features/documents/models/count_by_item.dart';
import 'package:vaps_erp/features/documents/models/document_request.dart';
import 'package:vaps_erp/features/documents/models/form_state_base.dart';
import 'package:vaps_erp/features/purchasing_management/documents/purchase_request/presentation/provider/expense_base_form_controller.dart';
import 'package:vaps_erp/features/purchasing_management/documents/purchase_request/presentation/provider/fixed_asset_base_form_controller.dart';
import 'package:vaps_erp/features/purchasing_management/documents/purchase_request/presentation/provider/purchase_request_form_controller.dart';
import 'package:vaps_erp/features/purchasing_management/documents/purchase_request/presentation/provider/service_base_form_controller.dart';
import 'package:vaps_erp/features/warehouses/domain/warehouse.dart';

part 'purchase_request_header_controller.g.dart';

class PurchaseRequestHeaderState with EquatableMixin {
  final String? docSerial;
  final String? externalDocNo;
  final DateTime? docDateTime;
  final DateTime? externalDocDateTime;
  final Warehouse? warehouse;
  final NameRef? project;
  final NameRef? respCenter;
  final List<FormStateBase> forms;

  num get sumFormsSubtotal {
    return forms.fold<num>(0, (sum, item) => sum + item.subTotal);
  }

  num sumQtyFromBasket(String id) {
    return forms
        .whereType<ProductFormStateBase>()
        .where((f) => f.product.id == id)
        .fold<num>(0, (sum, f) => sum + f.multiplyQtyCountByCoef);
  }

  factory PurchaseRequestHeaderState.initial() => PurchaseRequestHeaderState(
    docDateTime: DateTime.now(),
  );

  const PurchaseRequestHeaderState({
    this.docSerial,
    this.externalDocNo,
    this.docDateTime,
    this.externalDocDateTime,
    this.warehouse,
    this.project,
    this.respCenter,
    this.forms = const <FormStateBase>[],
  });

  PurchaseRequestHeaderState copyWith({
    String? docSerial,
    Nullable<String>? externalDocNo,
    DateTime? docDateTime,
    Nullable<DateTime>? externalDocDateTime,
    Warehouse? warehouse,
    Nullable<NameRef>? project,
    Nullable<NameRef>? respCenter,
    List<FormStateBase>? forms,
  }) {
    return PurchaseRequestHeaderState(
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
    return DocumentHeaderRequest(
      documentSerial: docSerial!,
      externalDocumentNumber: externalDocNo,
      documentDate: docDateTime!.toParce(),
      externalDocumentDate: externalDocDateTime?.toParce(),
      details: forms.asMap().entries.map((entry) {
        final lineNumber = entry.key + 1;
        final f = entry.value;

        return switch (f) {
          PurchaseRequestFormState e => DocumentLineRequest(
            lineNumber: lineNumber,
            itemType: e.itemType.value,
            itemId: e.product.id,
            quantity: e.qtyCount,
            unitId: e.selectedUnit.unitId,
            colors: e.colors,
            sizes: e.sizes,
            description: e.comment,
            warehouseId: warehouse!.id,
            projectId: e.project?.id,
            responsibilityCenterId: e.respCenter?.id,
            netWeight: 0,
            approvedUserId: null,
            closingReasonId: null,
            isClosed: false,
            isConfirmed: false,
            deliveryTypeId: null,
            deliveredQuantity: 0,
            deliveryDate: docDateTime!.toParce(),
          ),

          ServiceBaseFormState e => DocumentLineRequest(
            lineNumber: lineNumber,
            itemType: e.itemType.value,
            itemId: e.serviceItem!.id,
            quantity: e.qtyCount,
            unitId: e.selectedUnit?.id,
            description: e.comment,
            warehouseId: warehouse!.id,
            projectId: e.project?.id,
            responsibilityCenterId: e.respCenter?.id,
            approvedUserId: null,
            closingReasonId: null,
            isClosed: false,
            isConfirmed: false,
            deliveryTypeId: null,
            deliveredQuantity: 0,
            deliveryDate: docDateTime!.toParce(),
          ),

          ExpenseBaseFormState e => DocumentLineRequest(
            lineNumber: lineNumber,
            itemType: e.itemType.value,
            itemId: e.expense!.id,
            quantity: e.qtyCount,
            unitId: e.selectedUnit!.id,
            description: e.comment,
            warehouseId: warehouse!.id,
            projectId: e.project?.id,
            responsibilityCenterId: e.respCenter?.id,
            netWeight: 0,
            approvedUserId: null,
            closingReasonId: null,
            isClosed: false,
            isConfirmed: false,
            deliveryTypeId: null,
            deliveredQuantity: 0,
            deliveryDate: docDateTime!.toParce(),
          ),

          FixedAssetBaseFormState e => DocumentLineRequest(
            lineNumber: lineNumber,
            itemType: e.itemType.value,
            itemId: e.fixedAsset!.id,
            quantity: e.qtyCount,
            unitId: e.selectedUnit!.id,
            description: e.comment,
            warehouseId: warehouse!.id,
            projectId: e.project?.id,
            responsibilityCenterId: e.respCenter?.id,
            netWeight: 0,
            approvedUserId: null,
            closingReasonId: null,
            isClosed: false,
            isConfirmed: false,
            deliveryTypeId: null,
            deliveredQuantity: 0,
            deliveryDate: docDateTime!.toParce(),
          ),

          // на всякий
          _ => throw StateError('Unsupported form type: ${f.runtimeType}'),
        };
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
class PurchaseRequestHeaderController
    extends _$PurchaseRequestHeaderController {
  @override
  PurchaseRequestHeaderState build() {
    return PurchaseRequestHeaderState.initial();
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

  void setForms(List<FormStateBase> forms) {
    state = state.copyWith(forms: forms);
  }

  void removeAt(int index) {
    final newForms = [...state.forms];
    newForms.removeAt(index);
    state = state.copyWith(forms: newForms);
  }

  void mergeStockForms(Iterable<ProductFormStateBase> newForms) {
    final allForms = List<FormStateBase>.from(state.forms);

    for (final newForm in newForms) {
      final index = allForms.indexWhere(
        (e) =>
            e is PurchaseRequestFormState &&
            e.sameExceptQuantity(newForm as PurchaseRequestFormState),
      );

      if (index != -1) {
        if (allForms[index] case PurchaseRequestFormState existing) {
          allForms[index] = existing.copyWith(
            qtyCount: existing.qtyCount + newForm.qtyCount,
            sizes: CountByItem.sumItems(existing.sizes, newForm.sizes),
            colors: CountByItem.sumItems(existing.colors, newForm.colors),
          );
        }
      } else {
        allForms.add(newForm);
      }
    }

    setForms(allForms);
  }

  void mergeServiceForm(ServiceBaseFormState newForm) {
    final allForms = List<FormStateBase>.from(state.forms);

    final index = allForms.indexWhere(
      (e) => e is ServiceBaseFormState && e.sameExceptQuantity(newForm),
    );

    if (index != -1) {
      if (allForms[index] case ServiceBaseFormState existing) {
        allForms[index] = existing.copyWith(
          qtyCount: existing.qtyCount + newForm.qtyCount,
        );
      }
    } else {
      allForms.add(newForm);
    }

    setForms(allForms);
  }

  void mergeExpenseForm(ExpenseBaseFormState newForm) {
    final allForms = List<FormStateBase>.from(state.forms);

    final index = allForms.indexWhere(
      (e) => e is ExpenseBaseFormState && e.sameExceptQuantity(newForm),
    );

    if (index != -1) {
      if (allForms[index] case ExpenseBaseFormState existing) {
        allForms[index] = existing.copyWith(
          qtyCount: existing.qtyCount + newForm.qtyCount,
        );
      }
    } else {
      allForms.add(newForm);
    }

    setForms(allForms);
  }

  void mergeFixedAssetForm(FixedAssetBaseFormState newForm) {
    final allForms = List<FormStateBase>.from(state.forms);

    final index = allForms.indexWhere(
      (e) => e is FixedAssetBaseFormState && e.sameExceptQuantity(newForm),
    );

    if (index != -1) {
      if (allForms[index] case FixedAssetBaseFormState existing) {
        allForms[index] = existing.copyWith(
          qtyCount: existing.qtyCount + newForm.qtyCount,
        );
      }
    } else {
      allForms.add(newForm);
    }

    setForms(allForms);
  }

  void clear() {
    state = PurchaseRequestHeaderState.initial();
  }
}
