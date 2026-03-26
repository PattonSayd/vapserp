import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_library/ui_library.dart';
import 'package:vaps_erp/features/sale_management/documents/sale_waybill/presentation/sale_waybill_main_screen.dart';
import 'package:vaps_erp/features/documents/store_branch/domain/store_branch.dart';
import 'package:vaps_erp/features/documents/store_branch/store_branch_provider.dart';
import 'package:vaps_erp/features/products/presentation/components/product_groups_sheet.dart';
import 'package:vaps_erp/features/shared/check_circle_indocator.dart';
import 'package:vaps_erp/features/shared/paged_sliver_list_listener.dart';

class StoreBranchPickerField extends ConsumerWidget {
  const StoreBranchPickerField({
    this.initialValue,
    required this.onChanged,
    this.customerId,
    super.key,
    this.validator,
  });

  final String? customerId;
  final StoreBranch? initialValue;
  final ValueChanged<StoreBranch?> onChanged;
  final FormFieldValidator<StoreBranch>? validator;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ValueFormField<StoreBranch>(
      initialValue: initialValue,
      onChanged: onChanged,
      displayValue: (value) => value.name,
      validator: validator,
      onTap: (context, value) async {
        return openBottomSelection<StoreBranch>(
          routeName: 'StoreBranchPickerFieldRoute',
          context: context,
          isScrollControlled: true,
          builder: (context) => SearchableSheetBuilder(
            onPaginate: (query) => ref
                .read(storeBranchProvider(query, customerId).notifier)
                .paginate(),
            contentBuilder: (query) => PagedSliverBuilderListener<StoreBranch>(
              separatorBuilder: (_, __) =>
                  const Divider(height: 0, indent: 16, endIndent: 16),
              listener: (ref) =>
                  ref.watch(storeBranchProvider(query, customerId)),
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
        labelText: 'Branch',
        suffixIcon: Icon(Icons.arrow_drop_down),
      ),
    );
  }
}
