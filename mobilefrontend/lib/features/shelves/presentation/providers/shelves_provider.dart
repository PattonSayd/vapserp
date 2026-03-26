import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaps_erp/core/error_handling/app_exception.dart'
    show CancelException;
import 'package:vaps_erp/core/extensions/auto_dispose_ref_extension.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/definition_cards/presentation/groups_common_provider.dart';
import 'package:vaps_erp/features/definition_cards/shelves/shelf_dto.dart';
import 'package:vaps_erp/features/shelves/data/shelf_repo.dart';

part 'shelves_provider.g.dart';

@riverpod
FutureOr<PaginatedData<Shelf>> getShelves(
  Ref ref,
  QueryPageArgs args,
) async {
  final repo = ref.watch(shelfRepoProvider);
  final CancelToken cancelToken = ref.cancelToken();
  // Debouncing searches by delaying the request.
  // If the search was cancelled during this delay, the network request will
  // not be performed.
  if (args.query.isNotEmpty) {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    if (cancelToken.isCancelled) throw const CancelException();
  }
  return repo.getShelves(args, cancelToken: cancelToken);
}

@riverpod
class GetShelfById extends _$GetShelfById {
  @override
  FutureOr<ShelfDto?> build() => null;

  Future<void> getById(String id) async {
    state = const AsyncValue.loading();
    final repo = ref.watch(shelfRepoProvider);

    state = await AsyncValue.guard(() async {
      // return repo.getById(id);
    });
  }
}

@riverpod
class ShelfMutations extends _$ShelfMutations {
  ShelfRepo get repo => ref.watch(shelfRepoProvider);

  @override
  FutureOr<void> build() {}

  Future<void> create(ShelfRequest request) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await repo.create(request);
      ref.invalidate(getShelvesProvider);
    });
  }

  Future<void> delete(String id) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () async {
        await repo.delete(id);
        ref.invalidate(getShelvesProvider);
      },
    );
  }
}
