import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:ui_library/ui_library.dart';
import 'package:vaps_erp/features/documents/customer/customer_provider.dart';
import 'package:vaps_erp/features/documents/customer/domain/customer.dart';
import 'package:vaps_erp/features/sale_management/documents/sale_waybill/presentation/sale_waybill_main_screen.dart';
import 'package:vaps_erp/features/products/presentation/components/product_groups_sheet.dart';
import 'package:vaps_erp/features/shared/check_circle_indocator.dart';
import 'package:vaps_erp/features/shared/paged_sliver_list_listener.dart';

class CustomerPickerField extends StatelessWidget {
  const CustomerPickerField({
    super.key,
    this.initialValue,
    required this.onChanged,
    this.labelText,
    this.enabled = true,
  });

  final Customer? initialValue;
  final String? labelText;
  final bool enabled;
  final ValueChanged<Customer?> onChanged;

  @override
  Widget build(BuildContext context) {
    return ValueFormField<Customer>(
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
        return openBottomSelection<Customer>(
          context: context,
          isScrollControlled: true,
          routeName: 'CustomerPickerFieldRoute',
          builder: (context) => SearchableSheetBuilder(
            contentBuilder: (query) => PagedSliverBuilderListener<Customer>(
              separatorBuilder: (_, __) =>
                  const Divider(height: 0, indent: 16, endIndent: 16),
              listener: (ref) => ref.watch(customerProvider(query)),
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

      decoration: InputDecoration(
        enabled: true,
        labelText: labelText ?? 'Customer',
        suffixIcon: const Icon(Icons.arrow_drop_down),
      ),
    );
  }
}
