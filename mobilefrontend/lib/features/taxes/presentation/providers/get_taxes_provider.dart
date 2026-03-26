import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaps_erp/core/error_handling/app_exception.dart';
import 'package:vaps_erp/core/extensions/auto_dispose_ref_extension.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/definition_cards/presentation/groups_common_provider.dart';
import 'package:vaps_erp/features/taxes/data/tax_repo.dart';
import 'package:vaps_erp/features/taxes/domain/tax.dart';

part 'get_taxes_provider.g.dart';

@riverpod
FutureOr<PaginatedData<TaxBo>> getTaxes(Ref ref, QueryPageArgs args) async {
  final repo = ref.watch(taxRepoProvider);
  final CancelToken cancelToken = ref.cancelToken();
  // Debouncing searches by delaying the request.
  // If the search was cancelled during this delay, the network request will
  // not be performed.
  if (args.query.isNotEmpty) {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    if (cancelToken.isCancelled) throw const CancelException();
  }
  return repo.getTaxes(args, cancelToken: cancelToken);
}

@riverpod
class GetTaxById extends _$GetTaxById {
  @override
  FutureOr<TaxBo?> build() => null;

  Future<void> getById(String id) async {
    state = const AsyncValue.loading();
    final repo = ref.watch(taxRepoProvider);

    state = await AsyncValue.guard(() async {
      return repo.getById(id);
    });
  }
}
