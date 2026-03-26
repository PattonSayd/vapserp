import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_library/ui_library.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/features/documents/projects/project_provider.dart';
import 'package:vaps_erp/features/sale_management/documents/sale_waybill/presentation/sale_waybill_main_screen.dart';
import 'package:vaps_erp/features/products/presentation/components/product_groups_sheet.dart';
import 'package:vaps_erp/features/shared/check_circle_indocator.dart';
import 'package:vaps_erp/features/shared/paged_sliver_list_listener.dart';

class ProjectPickerField extends ConsumerWidget {
  const ProjectPickerField({
    this.initialValue,
    required this.onChanged,
    super.key,
  });

  final NameRef? initialValue;
  final ValueChanged<NameRef?> onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ValueFormField<NameRef>(
      useClearAction: true,
      initialValue: initialValue,
      onChanged: onChanged,
      displayValue: (value) => value.name,
      onTap: (context, value) async {
        return openBottomSelection<NameRef>(
          context: context,
          isScrollControlled: true,
          routeName: 'ProjectPickerFieldRoute',
          builder: (context) => SearchableSheetBuilder(
            onPaginate: (query) =>
                ref.read(projectProvider(query).notifier).paginate(),
            contentBuilder: (query) => PagedSliverBuilderListener<NameRef>(
              separatorBuilder: (_, __) =>
                  const Divider(height: 0, indent: 16, endIndent: 16),
              listener: (ref) => ref.watch(projectProvider(query)),
              itemBuilder: (_, item, index) {
                final isSelected = value?.id == item.id;
                return ListTile(
                  title: Text(item.name),
                  trailing: CheckCircleIndicator(isSelected: isSelected),
                  onTap: () => context.pop(item),
                );
              },
            ),
          ),
        );
      },

      decoration: const InputDecoration(
        enabled: true,
        labelText: 'Project',
        suffixIcon: Icon(Icons.arrow_drop_down),
      ),
    );
  }
}
