import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaps_erp/core/extensions/auto_dispose_ref_extension.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/documents/responsibility_center/responsibility_center_provider.dart';
import 'package:vaps_erp/features/definition_cards/data/repos/product_groups_repo.dart';
import 'package:vaps_erp/features/definition_cards/data/services/product_groups_service.dart';
import 'package:vaps_erp/features/definition_cards/presentation/groups_common_provider.dart';

part 'brands_provider.g.dart';

@Deprecated('remove it in future')
final getBrandsProvider = AsyncNotifierProvider.autoDispose
    .family<GetGroups, PaginatedData<NameRef>, QueryPageArgs>(
      (args) => GetGroups(args: args, path: ProductGroupsService.brand),
      name: 'getBrandsProvider',
    );

final brandModifierProvider =
    AsyncNotifierProvider.autoDispose<GroupModifier, void>(
      () => GroupModifier(path: ProductGroupsService.brand),
      name: 'brandModifierProvider',
    );

@Deprecated('remove it in future')
@riverpod
class BrandsNotifier extends _$BrandsNotifier with PagedNotifier<NameRef> {
  @override
  FutureOr<PaginatedData<NameRef>> build(String query) async {
    return loadData((query: query, page: 0));
  }

  @override
  FutureOr<PaginatedData<NameRef>> loadData(QueryPageArgs args) async {
    final repo = ref.watch(productGroupsRepoProvider);
    final cancelToken = ref.cancelToken();
    return repo.getGroups(
      args,
      path: ProductGroupsService.brand,
      cancelToken: cancelToken,
    );
  }
}
