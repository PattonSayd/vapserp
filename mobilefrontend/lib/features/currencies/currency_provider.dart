import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaps_erp/core/error_handling/app_exception.dart';
import 'package:vaps_erp/core/extensions/auto_dispose_ref_extension.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/auth/presentation/providers/auth_state_provider.dart';
import 'package:vaps_erp/features/currencies/data/currency_repository.dart';
import 'package:vaps_erp/features/currencies/doimain/currency.dart';
import 'package:vaps_erp/features/definition_cards/presentation/groups_common_provider.dart';
part 'currency_provider.g.dart';

final getCurrenciesProvider = FutureProvider.autoDispose
    .family<PaginatedData<Currency>, QueryPageArgs>(
      (ref, args) async {
        final repo = ref.watch(currencyRepoProvider);
        final cancelToken = ref.cancelToken();

        // Debouncing searches by delaying the request.
        // If the search was cancelled during this delay, the network request will
        // not be performed.
        if (args.query.isNotEmpty) {
          await Future<void>.delayed(const Duration(milliseconds: 300));
          if (cancelToken.isCancelled) throw const CancelException();
        }

        return repo.getCurrencies(args, cancelToken: cancelToken);
      },
      name: 'getCurrenciesProvider',
    );

@riverpod
class CurrentCurrencyNotifier extends _$CurrentCurrencyNotifier {
  @override
  Currency build() {
    final settings = ref.read(currentUserStateProvider).value?.settings;
    return settings?.defaultCurrency ?? const Currency.empty();
  }

  void update(Currency currency) {
    state = currency;
  }
}
