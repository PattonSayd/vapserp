import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaps_erp/core/extensions/auto_dispose_ref_extension.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/definition_cards/main_groups/main_group_cards_repository.dart';
import 'package:vaps_erp/features/documents/responsibility_center/responsibility_center_provider.dart';
import 'package:vaps_erp/features/definition_cards/presentation/groups_common_provider.dart';
part 'main_groups_provider.g.dart';

@riverpod
class MainGroupsNotifier extends _$MainGroupsNotifier
    with PagedNotifier<NameRef>, NameRefMixin {
  @override
  FutureOr<PaginatedData<NameRef>> build(String query) async {
    return loadData((query: query, page: 0));
  }

  @override
  FutureOr<PaginatedData<NameRef>> loadData(QueryPageArgs args) async {
    final repo = ref.watch(mainGroupCardsRepoProvider);
    final cancelToken = ref.cancelToken();
    return await repo.getGroups(args, cancelToken: cancelToken);
  }
}

@riverpod
class MainGroupsMutation extends _$MainGroupsMutation {
  @override
  FutureOr<void> build() {}

  MainGroupCardsRepo get _repo => ref.watch(mainGroupCardsRepoProvider);

  Future<void> create(String name) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () async {
        await _repo.create(name);
        ref.invalidate(mainGroupsProvider);
      },
    );
  }

  Future<void> patch(String id, String name, String query) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () async {
        await _repo.patch(id, name);
        ref.read(mainGroupsProvider(query).notifier).updateById(id, name);
      },
    );
  }

  Future<void> delete(String id, String query) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () async {
        await _repo.delete(id);
        ref.read(mainGroupsProvider(query).notifier).removeById(id);
      },
    );
  }
}

mixin NameRefMixin on PagedNotifier<NameRef> {
  void removeById(String id) {
    final current = state.value;
    if (current == null) return;
    final idx = current.content.indexWhere((e) => e.id == id);
    if (idx == -1) return;

    final items = [...current.content];
    items.removeAt(idx);

    state = AsyncData(current.copyWith(content: items));
  }

  void updateById(String id, String name) {
    final current = state.value;
    if (current == null) return;
    final idx = current.content.indexWhere((e) => e.id == id);
    if (idx == -1) return;

    final items = [...current.content];
    final old = items[idx];

    items[idx] = old.copyWith(name: name);

    state = AsyncData(current.copyWith(content: items));
  }
}
