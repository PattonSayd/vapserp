import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/features/colors/data/repos/color_group_details_repository.dart';
import 'package:vaps_erp/features/definition_cards/domain/color_group_details.dart';

// GET /api/color-group-details/getByColorGroupId/{id}
final getColorGroupDetailsByColorGroupIdProvider =
    AsyncNotifierProvider.autoDispose<
      ColorGroupDetailsByColorGroupId,
      ColorGroupDetails?
    >(
      ColorGroupDetailsByColorGroupId.new,
      name: 'getColorGroupDetailsByColorGroupIdProvider',
    );

class ColorGroupDetailsByColorGroupId
    extends AsyncNotifier<ColorGroupDetails?> {
  @override
  FutureOr<ColorGroupDetails>? build() => null;

  Future<void> get(String id) async {
    state = const AsyncValue.loading();
    final repo = ref.watch(colorGroupDetailsRepoProvider);

    state = await AsyncValue.guard(() async {
      return await repo.getByColorGroupId(id);
    });
  }
}
