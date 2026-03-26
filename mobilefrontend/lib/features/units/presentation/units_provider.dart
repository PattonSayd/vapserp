import 'dart:async';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaps_erp/core/error_handling/app_exception.dart';
import 'package:vaps_erp/core/extensions/auto_dispose_ref_extension.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/definition_cards/presentation/groups_common_provider.dart';
import 'package:vaps_erp/features/units/data/repos/units_repos.dart';
import 'package:vaps_erp/features/units/domain/unit.dart';

part 'units_provider.g.dart';

@riverpod
FutureOr<PaginatedData<Unit>> getUnits(Ref ref, QueryPageArgs arg) async {
  final repo = ref.watch(unitsRepoProvider);
  final cancelToken = ref.cancelToken();

  // Debouncing searches by delaying the request.
  // If the search was cancelled during this delay, the network request will
  // not be performed.
  if (arg.query.isNotEmpty) {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    if (cancelToken.isCancelled) throw const CancelException();
  }

  return repo.getUnits(arg, cancelToken: cancelToken);
}

@riverpod
class GetUnitById extends _$GetUnitById {
  @override
  FutureOr<Unit?> build() => null;

  Future<void> getById(String id) async {
    state = const AsyncValue.loading();
    final repo = ref.watch(unitsRepoProvider);

    state = await AsyncValue.guard(() async {
      return repo.getById(id);
    });
  }
}

@riverpod
class UnitMautations extends _$UnitMautations {
  @override
  FutureOr<void> build() {}

  Future<void> create(String code, int unitType) async {
    state = const AsyncValue.loading();
    final repo = ref.watch(unitsRepoProvider);
    state = await AsyncValue.guard(
      () async {
        await repo.create(code, unitType);
        ref.invalidate(getUnitsProvider);
      },
    );
  }

  Future<void> delete(String id) async {
    state = const AsyncValue.loading();
    final repo = ref.watch(unitsRepoProvider);
    state = await AsyncValue.guard(
      () async {
        await repo.delete(id);
        ref.invalidate(getUnitsProvider);
      },
    );
  }
}
