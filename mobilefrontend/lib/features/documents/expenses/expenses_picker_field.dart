import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:ui_library/ui_library.dart';
import 'package:vaps_erp/features/documents/expenses/domain/expenses_vm.dart';
import 'package:vaps_erp/features/documents/expenses/expenses_provider.dart';
import 'package:vaps_erp/features/sale_management/documents/sale_waybill/presentation/sale_waybill_main_screen.dart';
import 'package:vaps_erp/features/products/presentation/components/product_groups_sheet.dart';
import 'package:vaps_erp/features/shared/check_circle_indocator.dart';
import 'package:vaps_erp/features/shared/paged_sliver_list_listener.dart';

class ExpensesPickerField extends ConsumerWidget {
  const ExpensesPickerField({
    super.key,
    this.initialValue,
    required this.onChanged,
    this.enabled = true,
  });

  final ExpensesVm? initialValue;
  final bool enabled;
  final ValueChanged<ExpensesVm?> onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ValueFormField<ExpensesVm>(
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
        return openBottomSelection<ExpensesVm>(
          context: context,
          isScrollControlled: true,
          routeName: 'ExpensesPickerFieldRoute',
          builder: (context) => SearchableSheetBuilder(
            onPaginate: (value) =>
                ref.read(expensesProvider(value).notifier).paginate(),
            contentBuilder: (query) => PagedSliverBuilderListener<ExpensesVm>(
              separatorBuilder: (_, __) =>
                  const Divider(height: 0, indent: 16, endIndent: 16),
              listener: (ref) => ref.watch(expensesProvider(query)),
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
        labelText: 'Expenses',
        suffixIcon: Icon(Icons.arrow_drop_down),
      ),
    );
  }
}
