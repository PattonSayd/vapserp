import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_library/ui_library.dart';
import 'package:vaps_erp/features/documents/batch_number/batch_number_provider.dart';
import 'package:vaps_erp/features/documents/batch_number/domain/batch_number.dart';
import 'package:vaps_erp/features/sale_management/documents/sale_waybill/presentation/sale_waybill_main_screen.dart';
import 'package:vaps_erp/features/products/presentation/components/product_groups_sheet.dart';
import 'package:vaps_erp/features/shared/check_circle_indocator.dart';
import 'package:vaps_erp/features/shared/paged_sliver_list_listener.dart';

class BatchNumberPickerField extends ConsumerWidget {
  const BatchNumberPickerField({
    super.key,
    this.initialValue,
    required this.onChanged,
  });

  final BatchNumber? initialValue;
  final ValueChanged<BatchNumber?> onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ValueFormField<BatchNumber>(
      initialValue: initialValue,
      onChanged: onChanged,
      displayValue: (value) => value.code,
      validator: (value) {
        if (value == null) {
          return 'This field is required';
        }
        return null;
      },
      onTap: (context, value) async {
        return openBottomSelection<BatchNumber>(
          routeName: 'BatchNumberPickerFieldRoute',
          context: context,
          isScrollControlled: true,
          builder: (context) => SearchableSheetBuilder(
            onPaginate: (query) =>
                ref.read(batchNumberProvider(query).notifier).paginate(),
            contentBuilder: (query) => PagedSliverBuilderListener<BatchNumber>(
              separatorBuilder: (_, __) =>
                  const Divider(height: 0, indent: 16, endIndent: 16),
              listener: (ref) => ref.watch(batchNumberProvider(query)),
              itemBuilder: (_, item, index) {
                final isSelected = value?.id == item.id;
                return ListTile(
                  title: Text(item.code),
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
        labelText: 'Batch',
        suffixIcon: Icon(Icons.arrow_drop_down),
      ),
    );
  }
}
