import 'package:vaps_erp/features/documents/models/form_state_base.dart';
import 'package:vaps_erp/features/sale_management/documents/sale_waybill/presentation/sale_waybill_form_screen.dart';

mixin DiscountMixin on FormStateBase {
  num get discountValue;
  StockDiscountType get discountType;

  num get discountAmount {
    final st = subTotal;
    final dv = discountValue;

    switch (discountType) {
      case StockDiscountType.amount:
        return dv > st ? st : dv;
      case StockDiscountType.percent:
        final p = dv > 100 ? 100 : dv;
        return st * (p / 100);
      case StockDiscountType.gift:
        return subTotal;
    }
  }

  num get amountAfterDiscount {
    final v = subTotal - discountAmount;
    return v > 0 ? v : 0;
  }

  num get giftAmount => discountType == StockDiscountType.gift ? subTotal : 0;
}
