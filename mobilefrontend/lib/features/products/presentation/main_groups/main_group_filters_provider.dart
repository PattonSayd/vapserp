import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/core/providers/filter_options_provider.dart';
import 'package:vaps_erp/core/providers/provider_notifier_update.dart';

@Deprecated('remove it')
final hasAppliedMainGroupChipProvider = Provider.autoDispose<bool>(
  (Ref ref) {
    final Set<String> options = ref.watch(
      appliedMainGroupFiltersProvider,
    );
    return options.isNotEmpty;
  },
  name: 'hasAppliedMainGroupChipProvider',
);

final groupFilterOptionsProvider = NotifierProvider<FilterOptions, Set<String>>(
  () => FilterOptions(
    defaultValue: <String>{},
  ),
  name: 'groupFilterOptionsProvider',
);

final appliedMainGroupFiltersProvider =
    NotifierProvider<AppliedProductGroupFilters, Set<String>>(
      AppliedProductGroupFilters.new,
      name: 'appliedMainGroupFiltersProvider',
    );

class AppliedProductGroupFilters extends Notifier<Set<String>>
    with NotifierUpdate {
  @override
  Set<String> build() => <String>{};

  void applied() {
    final filters = ref.read(groupFilterOptionsProvider);
    if (!setEquals(filters, state)) {
      state = filters;
    }
  }

  void syncAppliedFilters() {
    final tempFilters = ref.read(groupFilterOptionsProvider.notifier);
    tempFilters.selectAll(state.toList());
  }

  void reset() => state = <String>{};
}
