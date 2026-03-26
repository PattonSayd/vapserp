import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/barcodes/data/repos/barcodes_repo.dart';

final getBarcodeUnitsProvider =
    FutureProvider.family<PaginatedData<NameRef>, String>((
      ref,
      stockId,
    ) async {
      final repo = ref.watch(barcodesRepoProvider);
      return await repo.getUnits(stockId);
    }, name: 'getBarcodeUnitsProvider');
