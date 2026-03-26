import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/core/error_handling/app_exception.dart';
import 'package:vaps_erp/core/extensions/auto_dispose_ref_extension.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/barcodes/data/repos/barcodes_repo.dart';
import 'package:vaps_erp/features/definition_cards/presentation/groups_common_provider.dart';
import 'package:vaps_erp/features/products/domain/entities/product_short.dart';

@Deprecated('Use getProducts in `ProductsNotifier` instead')
final getBarcodeStocksProvider = AsyncNotifierProvider.autoDispose
    .family<
      GetBarcodeStocksNotifier,
      PaginatedData<ProductShort>,
      QueryPageArgs
    >(
      GetBarcodeStocksNotifier.new,
      name: 'getBarcodeStocksProvider',
    );

class GetBarcodeStocksNotifier
    extends AsyncNotifier<PaginatedData<ProductShort>> {
  GetBarcodeStocksNotifier(this.arg);
  final QueryPageArgs arg;
  @override
  FutureOr<PaginatedData<ProductShort>> build() async => _getStocks();

  FutureOr<PaginatedData<ProductShort>> _getStocks() async {
    final repo = ref.watch(barcodesRepoProvider);
    final cancelToken = ref.cancelToken();

    // Debouncing searches by delaying the request.
    // If the search was cancelled during this delay, the network request will
    // not be performed.
    if (arg.query.isNotEmpty) {
      await Future<void>.delayed(const Duration(milliseconds: 400));
      if (cancelToken.isCancelled) throw const CancelException();
    }

    return repo.getStocks(arg, cancelToken: cancelToken);
  }
}
