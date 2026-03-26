import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/core/error_handling/app_exception.dart';
import 'package:vaps_erp/core/extensions/auto_dispose_ref_extension.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/colors/data/repos/color_group_details_repository.dart';
import 'package:vaps_erp/features/colors/data/services/color_group_service.dart';
import 'package:vaps_erp/features/definition_cards/domain/color_group_details.dart';
import 'package:vaps_erp/features/definition_cards/presentation/groups_common_provider.dart';
import 'package:vaps_erp/features/products/domain/entities/product_group.dart';
import 'package:vaps_erp/features/products/presentation/main_groups/main_group_filters_provider.dart';

final getColorGroupsProvider = AsyncNotifierProvider.autoDispose
    .family<GetGroups, PaginatedData<NameRef>, QueryPageArgs>(
      (args) => GetGroups(args: args, path: ColorGroupService.path),
      name: 'getColorGroupsProvider',
    );

final appliedColorFiltersProvider =
    NotifierProvider.autoDispose<AppliedProductGroupFilters, Set<String>>(
      AppliedProductGroupFilters.new,
      name: 'appliedColorFiltersProvider',
    );

final isSelectedColorsProvider = Provider.family.autoDispose<bool, String>(
  (Ref ref, String id) {
    final Set<String> options = ref.watch(groupFilterOptionsProvider);
    return options.contains(id);
  },
  name: 'isSelectedColorsProvider',
);

// TODO это getById
final colorGroupsDetailsLazyProvider =
    AsyncNotifierProvider.autoDispose<
      ColorGroupDetailsNotifier,
      PaginatedData<ColorGroupDetailsOld>?
    >(
      () => ColorGroupDetailsNotifier(),
      name: 'colorGroupsDetailsLazyProvider',
    );

class ColorGroupDetailsNotifier
    extends AsyncNotifier<PaginatedData<ColorGroupDetailsOld>?> {
  @override
  Future<PaginatedData<ColorGroupDetailsOld>>? build() => null;

  Future<void> getGroupDetail(String? groupColorId) async {
    state = const AsyncValue.loading();
    final repo = ref.watch(colorGroupDetailsRepoProvider);
    state = await AsyncValue.guard(() async {
      return await repo.getDetails(groupColorId);
    });
  }

  Set<String> get selectedColorIds {
    return state.value!.content.map((e) => e.color.id).toSet();
  }
}

final getColorGroupsDetailsProvider = FutureProvider.autoDispose
    .family<PaginatedData<ColorGroupDetailsOld>, QueryPageArgs>(
      (ref, args) async {
        final repo = ref.watch(colorGroupDetailsRepoProvider);
        final CancelToken cancelToken = ref.cancelToken();
        // Debouncing searches by delaying the request.
        // If the search was cancelled during this delay, the network request will
        // not be performed.
        if (args.query.isNotEmpty) {
          await Future<void>.delayed(const Duration(milliseconds: 300));
          if (cancelToken.isCancelled) throw const CancelException();
        }
        return repo.getColorGroupDetails(args, cancelToken: cancelToken);
      },
      name: 'getColorGroupsDetailsProvider',
    );
