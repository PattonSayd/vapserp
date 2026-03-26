import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/core/error_handling/app_exception.dart';
import 'package:vaps_erp/core/extensions/auto_dispose_ref_extension.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/definition_cards/presentation/groups_common_provider.dart';
import 'package:vaps_erp/features/sizes/data/repositories/size_group_details_repository.dart';
import 'package:vaps_erp/features/sizes/domain/size_group_details.dart';

final getSizeGroupDetailsProvider = FutureProvider.autoDispose
    .family<PaginatedData<SizeGroupDetails>, QueryPageArgs>(
      (ref, args) async {
        final repo = ref.watch(sizeGroupDetailsRepoProvider);
        final cancelToken = ref.cancelToken();

        // Debouncing searches by delaying the request.
        // If the search was cancelled during this delay, the network request will
        // not be performed.
        if (args.query.isNotEmpty) {
          await Future<void>.delayed(const Duration(milliseconds: 300));
          if (cancelToken.isCancelled) throw const CancelException();
        }

        return repo.getGroupDetails(args, cancelToken: cancelToken);
      },
      name: 'getSizeGroupDetailsProvider',
    );

final sizeGroupDetailsByIdLazyProvider =
    AsyncNotifierProvider.autoDispose<
      SizeGroupDetailsNotifier,
      SizeGroupDetails?
    >(
      () => SizeGroupDetailsNotifier(fetchType: DetailsQueryType.byId),
      name: 'sizeGroupDetailsByIdLazyProvider',
    );

final sizeGroupDetailsBySizeGroupIdLazyProvider =
    AsyncNotifierProvider.autoDispose<
      SizeGroupDetailsNotifier,
      SizeGroupDetails?
    >(
      () => SizeGroupDetailsNotifier(
        fetchType: DetailsQueryType.bySizeGroupId,
      ),
      name: 'sizeGroupDetailsBySizeGroupIdLazyProvider',
    );

// Разделения типов получения деталей для разных состояний провайдера
enum DetailsQueryType { byId, bySizeGroupId }

class SizeGroupDetailsNotifier extends AsyncNotifier<SizeGroupDetails?> {
  final DetailsQueryType fetchType;

  SizeGroupDetailsNotifier({required this.fetchType});

  @override
  FutureOr<SizeGroupDetails>? build() => null;

  Future<void> get(String id) async {
    state = const AsyncValue.loading();
    final repo = ref.watch(sizeGroupDetailsRepoProvider);
    state = await AsyncValue.guard(() async {
      return repo.get(id, type: fetchType);
    });
  }
}
