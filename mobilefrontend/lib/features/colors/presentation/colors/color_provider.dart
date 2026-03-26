import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/core/error_handling/app_exception.dart';
import 'package:vaps_erp/core/extensions/auto_dispose_ref_extension.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/colors/data/dtos/color_request.dart';
import 'package:vaps_erp/features/colors/data/repos/color_repository.dart';
import 'package:vaps_erp/features/colors/domain/color_entity.dart';
import 'package:vaps_erp/features/definition_cards/presentation/groups_common_provider.dart';

final getColorsProvider = FutureProvider.autoDispose
    .family<PaginatedData<ColorEntity>, QueryPageArgs>(
      (ref, args) async {
        final repo = ref.watch(colorRepoProvider);
        final CancelToken cancelToken = ref.cancelToken();
        // Debouncing searches by delaying the request.
        // If the search was cancelled during this delay, the network request will
        // not be performed.
        if (args.query.isNotEmpty) {
          await Future<void>.delayed(const Duration(milliseconds: 300));
          if (cancelToken.isCancelled) throw const CancelException();
        }
        return repo.getColors(args, cancelToken: cancelToken);
      },
      name: 'getColorsProvider',
    );

final colorMutationProvider =
    AsyncNotifierProvider<ColorMutationNotifier, void>(
      () => ColorMutationNotifier(),
      name: 'colorMutationProvider',
    );

class ColorMutationNotifier extends AsyncNotifier<void> {
  @override
  FutureOr<void> build() {}

  Future<void> create(ColorRequest request) async {
    state = const AsyncValue.loading();
    final repo = ref.watch(colorRepoProvider);
    state = await AsyncValue.guard(() async {
      await repo.create(request);
      ref.invalidate(getColorsProvider);
    });
  }

  Future<void> delete(String id) async {
    state = const AsyncValue.loading();
    final repo = ref.watch(colorRepoProvider);
    state = await AsyncValue.guard(() async {
      await repo.delete(id);
      ref.invalidate(getColorsProvider);
    });
  }
}
