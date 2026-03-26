import 'package:vaps_erp/core/mixins/calc_balance_mixin.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/services/api/helper_models/nullable.dart';
import 'package:vaps_erp/features/documents/batch_number/domain/batch_number.dart';
import 'package:vaps_erp/features/documents/models/count_by_item.dart';
import 'package:vaps_erp/features/products/domain/entities/product.dart';
import 'package:vaps_erp/features/products/domain/entities/product_unit_card.dart';
import 'package:vaps_erp/features/warehouses/domain/warehouse.dart';

abstract class ProductFormStateBase extends FormStateBase
    with CalcBalanceMixin {
  final Product product;
  final ProductUnitCard selectedUnit;
  final BatchNumber? batch;
  final List<CountByItem>? sizes;
  final List<CountByItem>? colors;
  final List<String>? serialNumbers;

  @override
  num get balance => selectedUnit.unitBalance;

  @override
  num get coefficient => selectedUnit.coefficient!;

  WarehousePolicy get policyValue =>
      warehouse.warehousePolicy.policyValue(product.canBelowZero);

  num get initialBalance => balance - addedQty;

  bool get allowDecimal => !product.oddOnly || !selectedUnit.mainUnit;

  ProductFormStateBase copyWith({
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
  });

  const ProductFormStateBase({
    required this.product,
    required this.selectedUnit,
    super.qtyCount,
    super.selectedPrice,
    super.comment,
    required super.warehouse,
    super.project,
    super.respCenter,
    this.sizes,
    this.colors,
    this.serialNumbers,
    this.batch,
    super.addedQty,
  });
}

abstract class FormStateBase {
  final num qtyCount;
  final num addedQty;
  final num selectedPrice;
  final String? comment;
  final Warehouse warehouse;
  final NameRef? project;
  final NameRef? respCenter;

  num get subTotal => qtyCount * selectedPrice;

  num get netAmount;

  const FormStateBase({
    this.qtyCount = 0,
    @Deprecated('use selectedUnit.price') this.selectedPrice = 0,
    this.comment,
    required this.warehouse,
    this.project,
    this.respCenter,
    this.addedQty = 0,
  });
}
