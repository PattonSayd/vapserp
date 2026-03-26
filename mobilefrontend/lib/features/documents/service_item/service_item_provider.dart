import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaps_erp/core/extensions/auto_dispose_ref_extension.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/definition_cards/presentation/groups_common_provider.dart';
import 'package:vaps_erp/features/documents/responsibility_center/responsibility_center_provider.dart';
import 'package:vaps_erp/features/documents/service_item/data/service_item_repository.dart';
import 'package:vaps_erp/features/documents/service_item/domain/service_item_vm.dart';
part 'service_item_provider.g.dart';

@riverpod
class ServiceItemNotifier extends _$ServiceItemNotifier
    with PagedNotifier<ServiceItemVm> {
  @override
  FutureOr<PaginatedData<ServiceItemVm>> build(String query) async {
    return loadData((query: query, page: 0));
  }

  @override
  FutureOr<PaginatedData<ServiceItemVm>> loadData(QueryPageArgs args) async {
    final repo = ref.watch(serviceItemRepositoryProvider);
    final CancelToken cancelToken = ref.cancelToken();
    return repo.getList(args, cancelToken: cancelToken);
  }
}
