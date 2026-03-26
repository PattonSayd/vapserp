import 'package:vaps_erp/core/extensions/num_extension.dart';

mixin CalcBalanceMixin {
  num get balance;
  num get qtyCount;
  num get coefficient;
  num get addedQty;

  num get divideBalanceByCoef {
    return (balance / coefficient).doubleOrInt();
  }

  num get multiplyQtyCountByCoef {
    return (qtyCount * coefficient).doubleOrInt();
  }

  num get divideAddedQtyByCoef {
    return (addedQty / coefficient).doubleOrInt();
  }

  num get recalcBalanceOnUnitChange {
    return (balance - divideAddedQtyByCoef).doubleOrInt();
  }
}
