import 'package:collection/collection.dart';
import 'package:equatable/equatable.dart';

import 'package:vaps_erp/core/services/api/helper_models/response_wrapper.dart';
import 'package:vaps_erp/features/documents/customer/domain/customer.dart';
import 'package:vaps_erp/features/documents/serial_number/serial_number.dart';
import 'package:vaps_erp/features/product_definitions/domain/product_type.dart';
import 'package:vaps_erp/features/products/data/dto/product_dto.dart';
import 'package:vaps_erp/features/products/domain/entities/price.dart';
import 'package:vaps_erp/features/products/domain/entities/product_unit_card.dart';
import 'package:vaps_erp/features/taxes/domain/tax.dart';

class Product with EquatableMixin {
  final String id;
  final String name;
  final String code;
  @Deprecated('remove it')
  final String? colorGroupId;
  @Deprecated('remove it')
  final String? sizeGroupId;
  final bool canBelowZero;
  final bool serialNumberTracking;
  final bool partialNumberTracking;
  final bool trackingByColor;
  final bool trackingBySize;
  final bool isDisabled;
  final bool oddOnly;
  final num? minLevel;
  final num? maxLevel;
  final List<ProductUnitCard> units;
  final List<ProductWarehouse> warehouses;
  final List<SerialNumber> serialNumbers;
  final Auditable? auditable;
  final bool availableForOrder;
  final bool availableForSale;
  final bool availableForPurchase;
  final bool availableForReturn;
  final TaxBo? taxes;
  final TaxBo? exciseTax;
  final num? roadTax;
  final List<Price> prices;
  final ProductType type;
  final num balance;

  bool get isColorAndSizeTracking => trackingByColor && trackingBySize;

  ProductUnitCard get mainUnit => units.firstWhere(
    (e) => e.mainUnit == true,
    orElse: () => units.first,
  );

  bool get hasTracking =>
      serialNumberTracking ||
      trackingByColor ||
      trackingBySize ||
      partialNumberTracking;

  @Deprecated('Remove it')
  num calcPrice({ProductUnitCard? selectedUnit, Customer? customer}) {
    final currentUnit = selectedUnit ?? mainUnit;

    if (prices.isEmpty) return 0;

    bool matchCustomer(Price p) =>
        p.priceType.id == customer?.priceType?.id &&
        p.currency?.id == customer?.currency.id;

    final current = prices.firstWhereOrNull(
      (p) => p.unit.id == currentUnit.unitId && matchCustomer(p),
    );

    if (current != null) return current.price;

    final priceMain = prices.firstWhereOrNull(
      (p) => p.unit.id == mainUnit.unitId && matchCustomer(p),
    );

    if (priceMain != null) {
      return priceMain.price * currentUnit.coefficient!;
    }

    final unitsById = {for (final u in units) u.unitId: u};
    final maxValue =
        prices.where(matchCustomer).map((price) {
          final unit = unitsById[price.unit.id];
          return price.price / unit!.coefficient!;
        }).maxOrNull ??
        0;

    return maxValue * currentUnit.coefficient!;
  }

  const Product({
    required this.id,
    required this.name,
    required this.code,
    this.colorGroupId,
    this.sizeGroupId,
    required this.canBelowZero,
    required this.serialNumberTracking,
    required this.partialNumberTracking,
    required this.trackingByColor,
    required this.trackingBySize,
    required this.isDisabled,
    required this.oddOnly,
    this.minLevel,
    this.maxLevel,
    required this.units,
    required this.warehouses,
    required this.serialNumbers,
    required this.availableForOrder,
    required this.availableForSale,
    required this.availableForPurchase,
    required this.availableForReturn,
    this.taxes,
    this.exciseTax,
    this.roadTax,
    required this.prices,
    required this.type,
    required this.balance,
    this.auditable,
  });

  @override
  List<Object?> get props => [
    id,
    name,
    code,
    canBelowZero,
    serialNumberTracking,
    partialNumberTracking,
    trackingByColor,
    trackingBySize,
    isDisabled,
    oddOnly,
    minLevel,
    maxLevel,
    units,
    warehouses,
    serialNumbers,
    auditable,
    availableForOrder,
    availableForSale,
    availableForPurchase,
    availableForReturn,
    taxes,
    exciseTax,
    roadTax,
    prices,
    type,
    balance,
  ];

  Product copyWith({
    String? id,
    String? name,
    String? code,
    bool? canBelowZero,
    bool? serialNumberTracking,
    bool? partialNumberTracking,
    bool? trackingByColor,
    bool? trackingBySize,
    bool? isDisabled,
    bool? oddOnly,
    num? minLevel,
    num? maxLevel,
    List<ProductUnitCard>? units,
    List<ProductWarehouse>? warehouses,
    List<SerialNumber>? serialNumbers,
    Auditable? auditable,
    bool? availableForOrder,
    bool? availableForSale,
    bool? availableForPurchase,
    bool? availableForReturn,
    TaxBo? taxes,
    TaxBo? exciseTax,
    num? roadTax,
    List<Price>? prices,
    ProductType? type,
    num? balance,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      code: code ?? this.code,
      canBelowZero: canBelowZero ?? this.canBelowZero,
      serialNumberTracking: serialNumberTracking ?? this.serialNumberTracking,
      partialNumberTracking:
          partialNumberTracking ?? this.partialNumberTracking,
      trackingByColor: trackingByColor ?? this.trackingByColor,
      trackingBySize: trackingBySize ?? this.trackingBySize,
      isDisabled: isDisabled ?? this.isDisabled,
      oddOnly: oddOnly ?? this.oddOnly,
      minLevel: minLevel ?? this.minLevel,
      maxLevel: maxLevel ?? this.maxLevel,
      units: units ?? this.units,
      warehouses: warehouses ?? this.warehouses,
      serialNumbers: serialNumbers ?? this.serialNumbers,
      auditable: auditable ?? this.auditable,
      availableForOrder: availableForOrder ?? this.availableForOrder,
      availableForSale: availableForSale ?? this.availableForSale,
      availableForPurchase: availableForPurchase ?? this.availableForPurchase,
      availableForReturn: availableForReturn ?? this.availableForReturn,
      taxes: taxes ?? this.taxes,
      exciseTax: exciseTax ?? this.exciseTax,
      roadTax: roadTax ?? this.roadTax,
      prices: prices ?? this.prices,
      type: type ?? this.type,
      balance: balance ?? this.balance,
    );
  }
}
