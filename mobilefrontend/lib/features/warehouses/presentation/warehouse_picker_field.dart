import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_library/ui_library.dart';
import 'package:vaps_erp/features/sale_management/documents/sale_waybill/presentation/sale_waybill_main_screen.dart';
import 'package:vaps_erp/features/products/presentation/components/product_groups_sheet.dart';
import 'package:vaps_erp/features/shared/check_circle_indocator.dart';
import 'package:vaps_erp/features/shared/paged_sliver_list_listener.dart';
import 'package:vaps_erp/features/warehouses/domain/warehouse.dart';
import 'package:vaps_erp/features/warehouses/presentation/providers/warehouse_provider.dart';

class WarehousePickerField extends ConsumerWidget {
  const WarehousePickerField({
    this.initialValue,
    required this.onChanged,
    this.enabled = true,
    this.disableIds,
    super.key,
    this.labelText,
    this.warehouseType,
  });

  final Warehouse? initialValue;
  final List<String?>? disableIds;
  final ValueChanged<Warehouse?> onChanged;
  final bool enabled;
  final String? labelText;
  final WarehouseType? warehouseType;

  FormFieldValidator<Warehouse?> validateWarehouse(BuildContext context) {
    return (value) {
      if (value == null) {
        return 'This field is required';
      }
      return null;
    };
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ValueFormField<Warehouse>(
      initialValue: initialValue,
      onChanged: onChanged,
      enabled: enabled,
      validator: validateWarehouse(context),
      displayValue: (value) =>
          '${value.name} - ${value.type.localize(context)}',
      onTap: (context, value) async {
        return openBottomSelection<Warehouse>(
          context: context,
          isScrollControlled: true,
          builder: (context) => SearchableSheetBuilder(
            onPaginate: (query) => ref
                .read(warehouseProvider(query, byType: warehouseType).notifier)
                .paginate(),
            contentBuilder: (query) => PagedSliverBuilderListener<Warehouse>(
              separatorBuilder: (_, __) =>
                  const Divider(height: 0, indent: 16, endIndent: 16),
              listener: (ref) =>
                  ref.watch(warehouseProvider(query, byType: warehouseType)),
              itemBuilder: (_, item, index) {
                final isSelected = value?.id == item.id;
                final isDisabled =
                    disableIds != null && disableIds!.contains(item.id);
                return ListTile(
                  enabled: !isDisabled,
                  title: Text('${item.name} - ${item.type.localize(context)}'),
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
        labelText: labelText ?? 'Warehouse',
        suffixIcon: const Icon(Icons.arrow_drop_down),
      ),
    );
  }
}
