import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/core/error_handling/app_exception.dart';
import 'package:vaps_erp/core/extensions/auto_dispose_ref_extension.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/definition_cards/data/dtos/product_group_request.dart';
import 'package:vaps_erp/features/definition_cards/data/repos/product_groups_repo.dart';

final _debug = !kReleaseMode && true;

typedef QueryPageArgs = ({int page, String query});

QueryPageArgs buildArgs({int page = 0, String query = ""}) {
  return (page: page, query: query);
}

class GetGroups extends AsyncNotifier<PaginatedData<NameRef>> {
  GetGroups({required this.path, required this.args});

  final String path;
  final QueryPageArgs args;

  @override
  FutureOr<PaginatedData<NameRef>> build() {
    ref.onDispose(() {
      if (_debug) {
        debugPrint('GetPagedGroups $path disposed');
      }
    });
    return _getGroups();
  }

  FutureOr<PaginatedData<NameRef>> _getGroups() async {
    final repo = ref.watch(productGroupsRepoProvider);
    final CancelToken cancelToken = ref.cancelToken();

    // Debouncing searches by delaying the request.
    // If the search was cancelled during this delay, the network request will
    // not be performed.
    if (args.query.isNotEmpty) {
      await Future<void>.delayed(const Duration(milliseconds: 300));
      if (cancelToken.isCancelled) throw const CancelException();
    }

    return repo.getGroups(args, path: path, cancelToken: cancelToken);
  }
}

class GroupModifier extends AsyncNotifier<void> {
  GroupModifier({
    required this.path,
  });

  final String path;

  @override
  FutureOr<void> build() {}

  Future<void> create(StockGroupCardsRequest request) async {
    state = const AsyncValue.loading();
    final repo = ref.watch(productGroupsRepoProvider);
    state = await AsyncValue.guard(
      () async => await repo.createGroup(request, path: path),
    );
  }

  Future<void> delete(StockGroupCardsRequest request) async {
    state = const AsyncValue.loading();
    final repo = ref.watch(productGroupsRepoProvider);
    state = await AsyncValue.guard(
      () async => repo.deleteGroup(request, path: path),
    );
  }
}
