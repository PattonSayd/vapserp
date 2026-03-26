import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_library/ui_library.dart';
import 'package:vaps_erp/features/definition_cards/subgroups/subgroup_cards_dto.dart';
import 'package:vaps_erp/features/definition_cards/subgroups/subgroups_provider.dart';
import 'package:vaps_erp/features/products/presentation/components/product_groups_sheet.dart';
import 'package:vaps_erp/features/products/presentation/main_groups/product_main_groups_filter_chip.dart';
import 'package:vaps_erp/features/shared/check_circle_indocator.dart';
import 'package:vaps_erp/features/shared/group_filter_chip.dart';
import 'package:vaps_erp/features/shared/paged_sliver_list_listener.dart';

class ProductSubgroupsFilterChip extends ConsumerWidget {
  const ProductSubgroupsFilterChip(
    this.subgroups, {
    super.key,
    this.mainGroupId,
    this.enable = true,
  });

  final ValueNotifier<Set<String>> subgroups;
  final String? mainGroupId;
  final bool enable;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ValueListenableBuilder(
      valueListenable: subgroups,
      builder: (context, value, child) {
        return GroupFilterChip(
          onDeleted: enable ? () => subgroups.value = <String>{} : null,
          selected: value.isNotEmpty,
          label: 'Subgroup',
          onSelected: enable
              ? (_) async {
                  final selected = await openBottomSelection<Set<String>>(
                    context: context,
                    isScrollControlled: true,
                    useSafeArea: true,
                    routeName: 'ProductSubgroupsSheet',
                    builder: (context) {
                      final Set<String> selectedIds = {...subgroups.value};
                      return Scaffold(
                        bottomNavigationBar: BottomApplyButtons(
                          onApplyTap: () => context.pop(selectedIds),
                        ),
                        body: SearchableSheetBuilder(
                          onPaginate: (query) => ref
                              .read(
                                subgroupsProvider(
                                  query,
                                  filters: mainGroupId,
                                ).notifier,
                              )
                              .paginate(),
                          contentBuilder: (query) => StatefulBuilder(
                            builder: (context, setState) {
                              return PagedSliverBuilderListener<SubgroupCards>(
                                separatorBuilder: (_, __) => const Divider(
                                  height: 0,
                                  indent: 16,
                                  endIndent: 16,
                                ),
                                listener: (ref) => ref.watch(
                                  subgroupsProvider(
                                    query,
                                    filters: mainGroupId,
                                  ),
                                ),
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

                  subgroups.value = selected ?? subgroups.value;
                }
              : null,
        );
      },
    );
  }
}
