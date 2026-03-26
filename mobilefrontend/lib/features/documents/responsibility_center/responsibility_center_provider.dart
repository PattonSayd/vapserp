import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaps_erp/core/error_handling/app_exception.dart';
import 'package:vaps_erp/core/extensions/auto_dispose_ref_extension.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/documents/responsibility_center/responsibility_center_repository.dart';
import 'package:vaps_erp/features/definition_cards/presentation/groups_common_provider.dart';
part 'responsibility_center_provider.g.dart';

final getRespCentersProvider = FutureProvider.autoDispose
    .family<PaginatedData<NameRef>, ({String query, int page})>(
      (ref, args) async {
        final repo = ref.watch(respCenterRepositoryProvider);
        final CancelToken cancelToken = ref.cancelToken();
        // Debouncing searches by delaying the request.
        // If the search was cancelled during this delay, the network request will
        // not be performed.
        if (args.query.isNotEmpty) {
          await Future<void>.delayed(const Duration(milliseconds: 300));
          if (cancelToken.isCancelled) throw const CancelException();
        }
        return repo.getRespCenters(args, cancelToken: cancelToken);
      },
      name: 'getRespCentersProvider',
    );

@riverpod
class RespCenterNotifier extends _$RespCenterNotifier
    with PagedNotifier<NameRef> {
  @override
  FutureOr<PaginatedData<NameRef>> build(String query) async {
    return loadData((query: query, page: 0));
  }

  @override
  FutureOr<PaginatedData<NameRef>> loadData(QueryPageArgs args) async {
    final repo = ref.watch(respCenterRepositoryProvider);
    final CancelToken cancelToken = ref.cancelToken();
    return repo.getRespCenters(args, cancelToken: cancelToken);
  }
}

mixin PagedNotifier<T> {
  set state(AsyncValue<PaginatedData<T>> newState);
  AsyncValue<PaginatedData<T>> get state;

  FutureOr<PaginatedData<T>> loadData(QueryPageArgs args);

  String get query;

  Future<void> paginate() async {
    final current = state.value;
    if (current == null) return;
    if (current.loadLocked) return;

    state = AsyncData(current.copyWith(isLoadingMore: true));

    state = await AsyncValue.guard<PaginatedData<T>>(() async {
      final next = await loadData((
        query: query,
        page: current.page + 1,
      ));

      return current.copyWith(
        content: [...current.content, ...next.content],
        isLoadingMore: false,
        pagination: next.pagination,
      );
    });
  }
}
