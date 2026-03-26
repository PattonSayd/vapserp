import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_library/ui_library.dart';
import 'package:vaps_erp/features/sale_management/documents/sale_waybill/presentation/sale_waybill_main_screen.dart';
import 'package:vaps_erp/features/products/domain/entities/product.dart';
import 'package:vaps_erp/features/products/presentation/components/product_groups_sheet.dart';
import 'package:vaps_erp/features/products/presentation/products_provider.dart';
import 'package:vaps_erp/features/shared/check_circle_indocator.dart';
import 'package:vaps_erp/features/shared/paged_sliver_list_listener.dart';

class ProductPickerField extends ConsumerWidget {
  const ProductPickerField({
    this.initialValue,
    required this.onChanged,
    super.key,
    this.enable = true,
  });

  final Product? initialValue;
  final ValueChanged<Product?> onChanged;
  final bool enable;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ValueFormField<Product>(
      initialValue: initialValue,
      onChanged: onChanged,
      enabled: enable,
      displayValue: (value) => value.name,
      validator: (value) {
        if (value == null) {
          return 'Please select a product';
        }
        return null;
      },
      onTap: (context, value) async {
        return openBottomSelection<Product>(
          context: context,
          isScrollControlled: true,
          routeName: 'ProductPickerFieldRoute',
          builder: (context) => SearchableSheetBuilder(
            onPaginate: (query) =>
                ref.read(productsProvider(query).notifier).paginate(),
            contentBuilder: (query) => PagedSliverBuilderListener<Product>(
              separatorBuilder: (_, __) =>
                  const Divider(height: 0, indent: 16, endIndent: 16),
              listener: (ref) => ref.watch(productsProvider(query)),
              itemBuilder: (_, item, index) {
                final isSelected = value?.id == item.id;
                return ListTile(
                  minTileHeight: 60,
                  title: Text(item.name),
                  subtitle: Text('CODE: ${item.code}'),
                  trailing: CheckCircleIndicator(isSelected: isSelected),
                  onTap: () async => context.pop(item),
                );
              },
            ),
          ),
        );
      },

      decoration: const InputDecoration(
        labelText: 'Product',
        suffixIcon: Icon(Icons.arrow_drop_down),
      ),
    );
  }
}
