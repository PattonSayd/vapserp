import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaps_erp/core/extensions/auto_dispose_ref_extension.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/definition_cards/brands/brand_cards_repository.dart';
import 'package:vaps_erp/features/definition_cards/main_groups/main_groups_provider.dart';
import 'package:vaps_erp/features/documents/responsibility_center/responsibility_center_provider.dart';
import 'package:vaps_erp/features/definition_cards/presentation/groups_common_provider.dart';
part 'brand_provider.g.dart';

@riverpod
class BrandsNotifier extends _$BrandsNotifier
    with PagedNotifier<NameRef>, NameRefMixin {
  @override
  FutureOr<PaginatedData<NameRef>> build(String query) async {
    return loadData((query: query, page: 0));
  }

  @override
  FutureOr<PaginatedData<NameRef>> loadData(QueryPageArgs args) async {
    final repo = ref.watch(brandCardsRepoProvider);
    final cancelToken = ref.cancelToken();
    return await repo.getGroups(args, cancelToken: cancelToken);
  }
}

@riverpod
class BrandsMutation extends _$BrandsMutation {
  @override
  FutureOr<void> build() {}

  BrandCardsRepo get _repo => ref.watch(brandCardsRepoProvider);

  Future<void> create(String name) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () async {
        await _repo.create(name);
        ref.invalidate(brandCardsRepoProvider);
      },
    );
  }

  Future<void> patch(String id, String name, String query) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () async {
        await _repo.patch(id, name);
        ref.read(brandsProvider(query).notifier).updateById(id, name);
      },
    );
  }

  Future<void> delete(String id, String query) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () async {
        await _repo.delete(id);
        ref.read(brandsProvider(query).notifier).removeById(id);
      },
    );
  }
}
