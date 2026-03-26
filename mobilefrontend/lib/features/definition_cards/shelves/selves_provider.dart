import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaps_erp/core/extensions/auto_dispose_ref_extension.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/definition_cards/shelves/shelf_cards_repository.dart';
import 'package:vaps_erp/features/definition_cards/shelves/shelf_dto.dart';
import 'package:vaps_erp/features/documents/responsibility_center/responsibility_center_provider.dart';
import 'package:vaps_erp/features/definition_cards/presentation/groups_common_provider.dart';
part 'selves_provider.g.dart';

@riverpod
class ShelvesNotifier extends _$ShelvesNotifier with PagedNotifier<Shelf> {
  @override
  FutureOr<PaginatedData<Shelf>> build(String query) async {
    return loadData((query: query, page: 0));
  }

  @override
  FutureOr<PaginatedData<Shelf>> loadData(QueryPageArgs args) async {
    final repo = ref.watch(shelfCardsRepoProvider);
    final cancelToken = ref.cancelToken();
    return await repo.getShelves(
      args,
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

  void updateById(ShelfRequest r) {
    final current = state.value;
    if (current == null) return;
    final idx = current.content.indexWhere((e) => e.id == r.id);
    if (idx == -1) return;

    final items = [...current.content];
    final old = items[idx];

    items[idx] = old.copyWith(name: r.name, description: r.description);

    state = AsyncData(current.copyWith(content: items));
  }
}

@riverpod
class ShelvesMutation extends _$ShelvesMutation {
  @override
  FutureOr<void> build() {}

  ShelfCardsRepo get _repo => ref.watch(shelfCardsRepoProvider);

  Future<void> create(ShelfRequest request) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () async {
        await _repo.create(request);
        ref.invalidate(shelvesProvider);
      },
    );
  }

  Future<void> patch(
    ShelfRequest request,
    String query,
  ) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () async {
        await _repo.patch(request);
        ref.read(shelvesProvider(query).notifier).updateById(request);
      },
    );
  }

  Future<void> delete(String id, String query) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () async {
        await _repo.delete(id);
        ref.read(shelvesProvider(query).notifier).removeById(id);
      },
    );
  }
}
