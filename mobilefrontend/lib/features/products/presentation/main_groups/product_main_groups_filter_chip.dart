import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_library/ui_library.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/features/definition_cards/main_groups/main_groups_provider.dart';
import 'package:vaps_erp/features/products/presentation/components/product_groups_sheet.dart';
import 'package:vaps_erp/features/shared/check_circle_indocator.dart';
import 'package:vaps_erp/features/shared/group_filter_chip.dart';
import 'package:vaps_erp/features/shared/paged_sliver_list_listener.dart';

class ProductMainGroupsFilterChip extends ConsumerWidget {
  const ProductMainGroupsFilterChip(
    this.mainGroups, {
    super.key,
  });

  final ValueNotifier<Set<String>> mainGroups;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ValueListenableBuilder(
      valueListenable: mainGroups,
      builder: (context, value, child) {
        return GroupFilterChip(
          selected: value.isNotEmpty,
          onDeleted: () => mainGroups.value = <String>{},
          label: 'Main groups',
          onSelected: (_) async {
            final selected = await openBottomSelection<Set<String>>(
              context: context,
              isScrollControlled: true,
              useSafeArea: true,
              routeName: 'ProductMainGroupsSheet',
              builder: (context) {
                final Set<String> selectedIds = {...mainGroups.value};
                return Scaffold(
                  bottomNavigationBar: BottomApplyButtons(
                    onApplyTap: () => context.pop(selectedIds),
                  ),
                  body: SearchableSheetBuilder(
                    onPaginate: (query) =>
                        ref.read(mainGroupsProvider(query).notifier).paginate(),
                    contentBuilder: (query) => StatefulBuilder(
                      builder: (context, setState) {
                        return PagedSliverBuilderListener<NameRef>(
                          separatorBuilder: (_, __) => const Divider(
                            height: 0,
                            indent: 16,
                            endIndent: 16,
                          ),
                          listener: (ref) =>
                              ref.watch(mainGroupsProvider(query)),
                          itemBuilder: (_, item, index) {
                            final isSelected = selectedIds.contains(
                              item.id,
                            );
                            return ListTile(
                              title: Text(item.name),
                              trailing: CheckCircleIndicator(
                                isSelected: isSelected,
                              ),
                              onTap: () {
                                setState(() {
                                  if (isSelected) {
                                    selectedIds.remove(item.id);
                                  } else {
                                    selectedIds.add(item.id);
                                  }
                                });
                              },
                            );
                          },
                        );
                      },
                    ),
                  ),
                );
              },
            );

            mainGroups.value = selected ?? mainGroups.value;
          },
        );
      },
    );
  }
}

class BottomApplyButtons extends StatelessWidget {
  const BottomApplyButtons({
    super.key,
    this.onApplyTap,
  });

  final VoidCallback? onApplyTap;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return ColoredBox(
      color: theme.colorScheme.surfaceBright,
      child: SafeArea(
        child: DecoratedBox(
          decoration: BoxDecoration(
            border: Border(
              top: BorderSide(
                color: theme.colorScheme.outline,
              ),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.only(
              left: 20.0,
              right: 20,
              top: 8,
            ),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      context.pop();
                    },
                    child: const Text('Cancel'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton(
                    onPressed: onApplyTap,
                    child: const Text('Apply'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
