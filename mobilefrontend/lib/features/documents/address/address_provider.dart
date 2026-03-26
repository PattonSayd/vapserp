import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaps_erp/core/extensions/auto_dispose_ref_extension.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/definition_cards/presentation/groups_common_provider.dart';
import 'package:vaps_erp/features/documents/address/data/address_dto.dart';
import 'package:vaps_erp/features/documents/address/data/address_repository.dart';
import 'package:vaps_erp/features/documents/responsibility_center/responsibility_center_provider.dart';
part 'address_provider.g.dart';

@riverpod
class AddressNotifier extends _$AddressNotifier with PagedNotifier<AddressVm> {
  @override
  FutureOr<PaginatedData<AddressVm>> build(
    String query,
    String? byCustomerId,
  ) async {
    return loadData((query: query, page: 0));
  }

  @override
  FutureOr<PaginatedData<AddressVm>> loadData(QueryPageArgs args) async {
    final repo = ref.watch(addressRepositoryProvider);
    final CancelToken cancelToken = ref.cancelToken();
    return repo.getAddresses(
      args,
      id: byCustomerId,
      cancelToken: cancelToken,
    );
  }
}
