import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:ui_library/ui_library.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/features/definition_cards/main_groups/main_groups_provider.dart';
import 'package:vaps_erp/features/sale_management/documents/sale_waybill/presentation/sale_waybill_main_screen.dart';
import 'package:vaps_erp/features/products/presentation/components/product_groups_sheet.dart';
import 'package:vaps_erp/features/shared/check_circle_indocator.dart';
import 'package:vaps_erp/features/shared/paged_sliver_list_listener.dart';

class MainGroupsPickerField extends StatelessWidget {
  const MainGroupsPickerField({
    super.key,
    this.initialValue,
    required this.onChanged,
    this.enabled = true,
  });

  final NameRef? initialValue;
  final bool enabled;
  final ValueChanged<NameRef?> onChanged;

  @override
  Widget build(BuildContext context) {
    return ValueFormField<NameRef>(
      initialValue: initialValue,
      enabled: enabled,
      onChanged: onChanged,
      validator: (value) {
        if (value == null) {
          return 'This field is required';
        }
        return null;
      },
      displayValue: (value) => value.name,
      onTap: (context, value) async {
        return openBottomSelection<NameRef>(
          context: context,
          isScrollControlled: true,
          routeName: 'MainGroupsPickerFieldRoute',
          builder: (context) => SearchableSheetBuilder(
            contentBuilder: (query) => PagedSliverBuilderListener<NameRef>(
              separatorBuilder: (_, __) =>
                  const Divider(height: 0, indent: 16, endIndent: 16),
              listener: (ref) => ref.watch(mainGroupsProvider(query)),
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
        labelText: 'Main groups',
        suffixIcon: Icon(Icons.arrow_drop_down),
      ),
    );
  }
}
