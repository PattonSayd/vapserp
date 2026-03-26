import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/core/error_handling/app_exception.dart'
    show CancelException;
import 'package:vaps_erp/core/extensions/auto_dispose_ref_extension.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/definition_cards/presentation/groups_common_provider.dart';
import 'package:vaps_erp/features/prices/data/price_type_repo.dart';
import 'package:vaps_erp/features/prices/domain/price_type.dart';

final getPriceTypesProvider = AsyncNotifierProvider.autoDispose
    .family<GetPriceTypeNotifier, PaginatedData<PriceType>, QueryPageArgs>(
      (args) => GetPriceTypeNotifier(args),
      name: 'priceTypeNotifierProvider',
    );

class GetPriceTypeNotifier extends AsyncNotifier<PaginatedData<PriceType>> {
  GetPriceTypeNotifier(this.args, {this.excludedFormula = false});
  final QueryPageArgs args;
  final bool excludedFormula;

  @override
  FutureOr<PaginatedData<PriceType>> build() async {
    final repo = ref.watch(priceTypeRepoProvider);
    final CancelToken cancelToken = ref.cancelToken();
    // Debouncing searches by delaying the request.
    // If the search was cancelled during this delay, the network request will
    // not be performed.
    if (args.query.isNotEmpty) {
      await Future<void>.delayed(const Duration(milliseconds: 300));
      if (cancelToken.isCancelled) throw const CancelException();
    }
    return repo.getPriceTypes(
      args,
      excludedFormula: excludedFormula,
      cancelToken: cancelToken,
    );
  }
}

final isPriceTypeExistsProvider =
    AsyncNotifierProvider.autoDispose<GetPricesTypesIsContainsNotifier, bool?>(
      GetPricesTypesIsContainsNotifier.new,
      name: 'isPriceTypeExistsProvider',
    );

class GetPricesTypesIsContainsNotifier extends AsyncNotifier<bool?> {
  @override
  FutureOr<bool>? build() => null;

  FutureOr<void> getPriceTypes() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final isExist = await ref.watch(
        getPriceTypesProvider((query: '', page: 0)).future,
      );

      return isExist.content.isNotEmpty;
    });
  }
}

final getPriceByIdProvider =
    AsyncNotifierProvider.autoDispose<GetPriceByIdNotifier, PriceType?>(
      GetPriceByIdNotifier.new,
      name: 'getPriceByIdProvider',
    );

class GetPriceByIdNotifier extends AsyncNotifier<PriceType?> {
  @override
  Future<PriceType>? build() => null;

  Future<void> getById(String id) async {
    state = const AsyncValue.loading();
    final repo = ref.watch(priceTypeRepoProvider);

    state = await AsyncValue.guard(() async {
      return repo.getById(id);
    });
  }
}
