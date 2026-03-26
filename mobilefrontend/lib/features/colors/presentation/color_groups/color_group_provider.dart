import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/core/error_handling/app_exception.dart';
import 'package:vaps_erp/core/extensions/auto_dispose_ref_extension.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/colors/data/repos/color_group_repository.dart';
import 'package:vaps_erp/features/definition_cards/presentation/groups_common_provider.dart';

final getColorGroupsProvider = FutureProvider.autoDispose
    .family<PaginatedData<NameRef>, QueryPageArgs>(
      (ref, args) async {
        final repo = ref.watch(colorGroupRepoProvider);
        final CancelToken cancelToken = ref.cancelToken();
        // Debouncing searches by delaying the request.
        // If the search was cancelled during this delay, the network request will
        // not be performed.
        if (args.query.isNotEmpty) {
          await Future<void>.delayed(const Duration(milliseconds: 300));
          if (cancelToken.isCancelled) throw const CancelException();
        }
        return repo.getGroups(args, cancelToken: cancelToken);
      },
      name: 'getColorGroupsProvider',
    );

// final colorGroupMutationProvider =
//     AsyncNotifierProvider<ColorGroupMutationNotifier, void>(
//       () => ColorGroupMutationNotifier(),
//       name: 'colorGroupMutationProvider',
//     );

// class ColorGroupMutationNotifier extends AsyncNotifier<void> {
//   @override
//   FutureOr<void> build() {}

//   Future<void> create(ColorRequest request) async {
//     state = const AsyncValue.loading();
//     final repo = ref.watch(colorRepoProvider);
//     state = await AsyncValue.guard(() async {
//       await repo.create(request);
//       ref.invalidate(getColorsProvider);
//     });
//   }

//   Future<void> delete(String id) async {
//     state = const AsyncValue.loading();
//     final repo = ref.watch(colorRepoProvider);
//     state = await AsyncValue.guard(() async {
//       await repo.delete(id);
//       ref.invalidate(getColorsProvider);
//     });
//   }
// }
