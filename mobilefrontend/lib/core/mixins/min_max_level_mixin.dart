import 'package:vaps_erp/features/documents/models/form_state_base.dart';

mixin MinLevelMixin on ProductFormStateBase {
  bool get isMinLevelEnabled {
    return minAllowedLimit > 0 && qtyCount > minAllowedLimit;
  }

  num get minAllowedLimit {
    final minLevel = selectedUnit.unitMinLevel;
    if (minLevel <= 0) return 0;
    final minAllowed = minLevel / selectedUnit.coefficient!;
    return (recalcBalanceOnUnitChange - minAllowed);
  }
}

mixin MaxLevelMixin on ProductFormStateBase {
  bool get isMaxLevelEnabled {
    return maxAllowedLimit > 0 && qtyCount > maxAllowedLimit;
  }

  num get maxAllowedLimit {
    final maxLevel = selectedUnit.unitMaxLevel;
    if (maxLevel <= 0) return 0;
    final maxAllowed = maxLevel / selectedUnit.coefficient!;
    return maxAllowed - recalcBalanceOnUnitChange;
  }
}
