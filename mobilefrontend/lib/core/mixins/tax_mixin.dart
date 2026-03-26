import 'package:vaps_erp/features/documents/models/form_state_base.dart';

mixin TaxMixin on ProductFormStateBase {
  num get amountAfterDiscount;

  num get roadTaxAmount =>
      (product.roadTax ?? 0) * qtyCount * selectedUnit.coefficient!;

  num get exciseTaxAmount {
    final excRate = product.exciseTax?.taxValue ?? 0;
    return amountAfterDiscount * (excRate / 100);
  }

  num get vatAmount {
    final vatRate = product.taxes?.taxValue ?? 0;
    final vatBase = amountAfterDiscount + exciseTaxAmount + roadTaxAmount;
    return vatBase * (vatRate / 100);
  }

  num get totalTaxAmount => roadTaxAmount + exciseTaxAmount + vatAmount;
}

// mixin TaxAccountMixin {
//   Customer? get customer;
//   num get amountAfterDiscount;

//   num get omvTaxAmount {
//     final vatRate = customer?.omvTaxType?.taxValue ?? 0;
//     return amountAfterDiscount * (vatRate / 100);
//   }

//   num get vatAmount {
//     final vatRate = product.taxes?.taxValue ?? 0;
//     final vatBase = amountAfterDiscount + exciseTaxAmount + roadTaxAmount;
//     return vatBase * (vatRate / 100);
//   }
// }
