import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_library/ui_library.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/features/definition_cards/presentation/manufacturers/manufacturers_provider.dart';
import 'package:vaps_erp/features/products/presentation/main_groups/product_main_groups_filter_chip.dart';
import 'package:vaps_erp/features/products/presentation/components/product_groups_sheet.dart';
import 'package:vaps_erp/features/shared/check_circle_indocator.dart';
import 'package:vaps_erp/features/shared/group_filter_chip.dart';
import 'package:vaps_erp/features/shared/paged_sliver_list_listener.dart';

class ProductManufacturersFilterChip extends ConsumerWidget {
  const ProductManufacturersFilterChip(
    this.manufacturers, {
    super.key,
  });

  final ValueNotifier<Set<String>> manufacturers;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ValueListenableBuilder(
      valueListenable: manufacturers,
      builder: (context, value, child) {
        return GroupFilterChip(
          selected: value.isNotEmpty,
          onDeleted: () => manufacturers.value = <String>{},
          label: 'Manufacturers',
          onSelected: (_) async {
            final selected = await openBottomSelection<Set<String>>(
              context: context,
              isScrollControlled: true,
              useSafeArea: true,
              routeName: 'ProductManufacturersSheet',
              builder: (context) {
                final Set<String> selectedIds = {...manufacturers.value};
                return Scaffold(
                  bottomNavigationBar: BottomApplyButtons(
                    onApplyTap: () => context.pop(selectedIds),
                  ),
                  body: SearchableSheetBuilder(
                    onPaginate: (query) => ref
                        .read(manufacturersProvider(query).notifier)
                        .paginate(),
                    contentBuilder: (query) => StatefulBuilder(
                      builder: (context, setState) {
                        return PagedSliverBuilderListener<NameRef>(
                          separatorBuilder: (_, __) => const Divider(
                            height: 0,
                            indent: 16,
                            endIndent: 16,
                          ),
                          listener: (ref) =>
                              ref.watch(manufacturersProvider(query)),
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

            manufacturers.value = selected ?? manufacturers.value;
          },
        );
      },
    );
  }
}
