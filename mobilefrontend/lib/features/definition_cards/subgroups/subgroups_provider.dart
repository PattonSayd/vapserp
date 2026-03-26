import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaps_erp/core/extensions/auto_dispose_ref_extension.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/definition_cards/subgroups/subgroup_cards_dto.dart';
import 'package:vaps_erp/features/definition_cards/subgroups/subgroup_cards_repository.dart';
import 'package:vaps_erp/features/documents/responsibility_center/responsibility_center_provider.dart';
import 'package:vaps_erp/features/definition_cards/presentation/groups_common_provider.dart';
part 'subgroups_provider.g.dart';

@riverpod
class SubgroupsNotifier extends _$SubgroupsNotifier
    with PagedNotifier<SubgroupCards> {
  @override
  FutureOr<PaginatedData<SubgroupCards>> build(
    String query, {
    String? filters,
  }) async {
    return loadData((query: query, page: 0));
  }

  @override
  FutureOr<PaginatedData<SubgroupCards>> loadData(QueryPageArgs args) async {
    final repo = ref.watch(subgroupCardsRepoProvider);
    final cancelToken = ref.cancelToken();
    return await repo.getGroups(
      args,
      filters: filters,
      cancelToken: cancelToken,
    );
  }

  void removeById(String id) {
    final current = state.value;
    if (current == null) return;
    final idx = current.content.indexWhere((e) => e.id == id);
    if (idx == -1) return;

    final items = [...current.content];
    items.removeAt(idx);

    state = AsyncData(current.copyWith(content: items));
  }

  void updateById(SubgroupCards param) {
    final current = state.value;
    if (current == null) return;
    final idx = current.content.indexWhere((e) => e.id == param.id);
    if (idx == -1) return;

    final items = [...current.content];
    final old = items[idx];

    items[idx] = old.copyWith(
      name: param.name,
      stockMainGroup: param.stockMainGroup,
    );

    state = AsyncData(current.copyWith(content: items));
  }
}

@riverpod
class SubgroupsMutation extends _$SubgroupsMutation {
  @override
  FutureOr<void> build() {}

  SubgroupCardsRepo get _repo => ref.watch(subgroupCardsRepoProvider);

  Future<void> create(SubgroupCards param) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () async {
        await _repo.create(param);
        ref.invalidate(subgroupsProvider);
      },
    );
  }

  Future<void> patch(
    SubgroupCards param,
    String filters,
    String query,
  ) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () async {
        await _repo.patch(param);
        ref
            .read(
              subgroupsProvider(
                query,
                filters: filters,
              ).notifier,
            )
            .updateById(param);
      },
    );
  }

  Future<void> delete(String id, String filters, String query) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () async {
        await _repo.delete(id);
        ref
            .read(subgroupsProvider(query, filters: filters).notifier)
            .removeById(id);
      },
    );
  }
}
