import 'package:vaps_erp/features/documents/customer/domain/customer.dart';
import 'package:vaps_erp/features/documents/store_branch/domain/store_branch.dart';

mixin CustomerMixin {
  StoreBranch? get branch;
  Customer? get customer;

  bool get hasChainOfStores => customer?.chainOfStores ?? false;
}
