import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaps_erp/core/error_handling/app_exception.dart';
import 'package:vaps_erp/core/extensions/auto_dispose_ref_extension.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/documents/batch_number/data/batch_repository.dart';
import 'package:vaps_erp/features/documents/batch_number/domain/batch_number.dart';
import 'package:vaps_erp/features/documents/responsibility_center/responsibility_center_provider.dart';
import 'package:vaps_erp/features/definition_cards/presentation/groups_common_provider.dart';

part 'batch_number_provider.g.dart';

@Deprecated('Use BatchNumberNotifier instead')
final getBatchNumbersProvider = FutureProvider.autoDispose
    .family<PaginatedData<BatchNumber>, QueryPageArgs>(
      (ref, args) async {
        final repo = ref.watch(batchRepositoryProvider);
        final CancelToken cancelToken = ref.cancelToken();
        // Debouncing searches by delaying the request.
        // If the search was cancelled during this delay, the network request will
        // not be performed.
        if (args.query.isNotEmpty) {
          await Future<void>.delayed(const Duration(milliseconds: 300));
          if (cancelToken.isCancelled) throw const CancelException();
        }
        return repo.getBatchNumbers(args, cancelToken: cancelToken);
      },
      name: 'getBatchNumbersProvider',
    );

@riverpod
class BatchNumberNotifier extends _$BatchNumberNotifier
    with PagedNotifier<BatchNumber> {
  @override
  FutureOr<PaginatedData<BatchNumber>> build(
    String query,
  ) async {
    return loadData((query: query, page: 0));
  }

  @override
  FutureOr<PaginatedData<BatchNumber>> loadData(QueryPageArgs args) async {
    final repo = ref.watch(batchRepositoryProvider);
    final CancelToken cancelToken = ref.cancelToken();
    return repo.getBatchNumbers(args, cancelToken: cancelToken);
  }
}
