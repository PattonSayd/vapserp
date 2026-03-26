import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaps_erp/core/extensions/auto_dispose_ref_extension.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/definition_cards/main_groups/main_groups_provider.dart';
import 'package:vaps_erp/features/definition_cards/manufactures/manufacturer_cards_repository.dart';
import 'package:vaps_erp/features/documents/responsibility_center/responsibility_center_provider.dart';
import 'package:vaps_erp/features/definition_cards/presentation/groups_common_provider.dart';
part 'manufacturers_provider.g.dart';

@riverpod
class ManufacturersNotifier extends _$ManufacturersNotifier
    with PagedNotifier<NameRef>, NameRefMixin {
  @override
  FutureOr<PaginatedData<NameRef>> build(String query) async {
    return loadData((query: query, page: 0));
  }

  @override
  FutureOr<PaginatedData<NameRef>> loadData(QueryPageArgs args) async {
    final repo = ref.watch(manufacturerCardsRepoProvider);
    final cancelToken = ref.cancelToken();
    return await repo.getGroups(args, cancelToken: cancelToken);
  }
}

@riverpod
class ManufacturersMutation extends _$ManufacturersMutation {
  @override
  FutureOr<void> build() {}

  ManufacturerCardsRepo get _repo => ref.watch(manufacturerCardsRepoProvider);

  Future<void> create(String name) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () async {
        await _repo.create(name);
        ref.invalidate(manufacturerCardsRepoProvider);
      },
    );
  }

  Future<void> patch(String id, String name, String query) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () async {
        await _repo.patch(id, name);
        ref.read(manufacturersProvider(query).notifier).updateById(id, name);
      },
    );
  }

  Future<void> delete(String id, String query) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () async {
        await _repo.delete(id);
        ref.read(manufacturersProvider(query).notifier).removeById(id);
      },
    );
  }
}
