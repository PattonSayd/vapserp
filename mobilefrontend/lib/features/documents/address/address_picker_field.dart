import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:ui_library/ui_library.dart';
import 'package:vaps_erp/features/documents/address/address_provider.dart';
import 'package:vaps_erp/features/documents/address/data/address_dto.dart';
import 'package:vaps_erp/features/sale_management/documents/sale_waybill/presentation/sale_waybill_main_screen.dart';
import 'package:vaps_erp/features/products/presentation/components/product_groups_sheet.dart';
import 'package:vaps_erp/features/shared/check_circle_indocator.dart';
import 'package:vaps_erp/features/shared/paged_sliver_list_listener.dart';

class AddressPickerField extends ConsumerWidget {
  const AddressPickerField({
    super.key,
    this.initialValue,
    required this.onChanged,
    this.enabled = true,
    this.customerId,
  });

  final String? customerId;
  final AddressVm? initialValue;
  final bool enabled;
  final ValueChanged<AddressVm?> onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ValueFormField<AddressVm>(
      initialValue: initialValue,
      useClearAction: true,
      enabled: enabled,
      onChanged: onChanged,
      displayValue: (value) => value.address,
      onTap: (context, value) async {
        return openBottomSelection<AddressVm>(
          context: context,
          isScrollControlled: true,
          routeName: 'AddressPickerFieldRoute',
          builder: (context) => SearchableSheetBuilder(
            onPaginate: (value) => ref
                .read(addressProvider(value, customerId).notifier)
                .paginate(),
            contentBuilder: (query) => PagedSliverBuilderListener<AddressVm>(
              separatorBuilder: (_, __) =>
                  const Divider(height: 0, indent: 16, endIndent: 16),
              listener: (ref) => ref.watch(addressProvider(query, customerId)),
              itemBuilder: (_, item, index) {
                final isSelected = value?.id == item.id;
                return ListTile(
                  title: Text(item.address),
                  trailing: CheckCircleIndicator(isSelected: isSelected),
                  onTap: () => context.pop(item),
                );
              },
            ),
          ),
        );
      },

      decoration: InputDecoration(
        enabled: enabled,
        labelText: 'Address',
        suffixIcon: const Icon(Icons.arrow_drop_down),
      ),
    );
  }
}
