import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaps_erp/core/extensions/auto_dispose_ref_extension.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/definition_cards/presentation/groups_common_provider.dart';
import 'package:vaps_erp/features/documents/fixed_asset/data/fixed_asset_repository.dart';
import 'package:vaps_erp/features/documents/fixed_asset/domain/fixed_asset_vm.dart';
import 'package:vaps_erp/features/documents/responsibility_center/responsibility_center_provider.dart';
part 'fixed_asset_provider.g.dart';

@riverpod
class FixedAssetNotifier extends _$FixedAssetNotifier
    with PagedNotifier<FixedAssetVm> {
  @override
  FutureOr<PaginatedData<FixedAssetVm>> build(String query) async {
    return loadData((query: query, page: 0));
  }

  @override
  FutureOr<PaginatedData<FixedAssetVm>> loadData(QueryPageArgs args) async {
    final repo = ref.watch(fixedAssetRepositoryProvider);
    final CancelToken cancelToken = ref.cancelToken();
    return repo.getList(args, cancelToken: cancelToken);
  }
}
