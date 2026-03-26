import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:ui_library/ui_library.dart';
import 'package:vaps_erp/features/documents/fixed_asset/domain/fixed_asset_vm.dart';
import 'package:vaps_erp/features/documents/fixed_asset/fixed_asset_provider.dart';
import 'package:vaps_erp/features/sale_management/documents/sale_waybill/presentation/sale_waybill_main_screen.dart';
import 'package:vaps_erp/features/products/presentation/components/product_groups_sheet.dart';
import 'package:vaps_erp/features/shared/check_circle_indocator.dart';
import 'package:vaps_erp/features/shared/paged_sliver_list_listener.dart';

class FixedAssetPickerField extends ConsumerWidget {
  const FixedAssetPickerField({
    super.key,
    this.initialValue,
    required this.onChanged,
    this.enabled = true,
  });

  final FixedAssetVm? initialValue;
  final bool enabled;
  final ValueChanged<FixedAssetVm?> onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ValueFormField<FixedAssetVm>(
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
        return openBottomSelection<FixedAssetVm>(
          context: context,
          isScrollControlled: true,
          routeName: 'FixedAssetPickerFieldRoute',
          builder: (context) => SearchableSheetBuilder(
            onPaginate: (value) =>
                ref.read(fixedAssetProvider(value).notifier).paginate(),
            contentBuilder: (query) => PagedSliverBuilderListener<FixedAssetVm>(
              separatorBuilder: (_, __) =>
                  const Divider(height: 0, indent: 16, endIndent: 16),
              listener: (ref) => ref.watch(fixedAssetProvider(query)),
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
        labelText: 'Fixed asset',
        suffixIcon: Icon(Icons.arrow_drop_down),
      ),
    );
  }
}
