import 'package:equatable/equatable.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/services/api/helper_models/nullable.dart';
import 'package:vaps_erp/features/documents/models/form_state_base.dart';
import 'package:vaps_erp/features/warehouses/domain/warehouse.dart';

abstract class HeaderStateBase<F extends ProductFormStateBase>
    with EquatableMixin {
  final String? docSerial;
  final String? externalDocNo;
  final DateTime? docDateTime;
  final DateTime? externalDocDateTime;
  final Warehouse? warehouse;
  final NameRef? project;
  final NameRef? respCenter;
  final List<F> forms;

  const HeaderStateBase({
    this.docSerial,
    this.externalDocNo,
    this.docDateTime,
    this.externalDocDateTime,
    this.warehouse,
    this.project,
    this.respCenter,
    required this.forms,
  });

  num sumQtyFromBasket(String id) {
    return forms
        .where((f) => f.product.id == id)
        .fold<num>(0, (sum, f) => sum + f.multiplyQtyCountByCoef);
  }

  HeaderStateBase<F> copyWith({
    String? docSerial,
    Nullable<String>? externalDocNo,
    DateTime? docDateTime,
    Nullable<DateTime>? externalDocDateTime,
    Warehouse? warehouse,
    Nullable<NameRef>? project,
    Nullable<NameRef>? respCenter,
    List<F>? forms,
  });
}
