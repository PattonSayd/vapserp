import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_library/ui_library.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/utils/validation/required_validator.dart';
import 'package:vaps_erp/core/utils/validation/value_validator.dart';
import 'package:vaps_erp/features/prices/presentation/price_type_definitions_screen.dart';
import 'package:vaps_erp/features/product_definitions/domain/product_barcode_data.dart';
import 'package:vaps_erp/features/product_definitions/domain/product_warehouse_data.dart';
import 'package:vaps_erp/features/product_definitions/presentation/product_definition_screen.dart';
import 'package:vaps_erp/features/product_definitions/presentation/product_groups_def_screen.dart';
import 'package:vaps_erp/features/shared/check_circle_indocator.dart';
import 'package:vaps_erp/features/shared/controllers/enum_editing_controller.dart';
import 'package:vaps_erp/features/shared/sliver_bar_imply.dart';
import 'package:vaps_erp/features/shared/popups/entry_popup.dart';
import 'package:vaps_erp/features/warehouses/domain/warehouse.dart';
import 'package:vaps_erp/features/warehouses/presentation/providers/get_warehouse_provider.dart';

@RoutePage()
class ProductWarehousesDefScreen extends StatefulWidget {
  const ProductWarehousesDefScreen({
    super.key,
    this.warehouses,
  });

  final List<ProductWarehouseData>? warehouses;

  @override
  State<ProductWarehousesDefScreen> createState() =>
      _ProductWarehousesDefScreenState();
}

class _ProductWarehousesDefScreenState
    extends State<ProductWarehousesDefScreen> {
  final List<ProductWarehouseData> _warehouses = <ProductWarehouseData>[];

  @override
  void initState() {
    super.initState();
    if (widget.warehouses != null) {
      _warehouses.addAll(widget.warehouses!);
    }
  }

  @override
  void dispose() {
    super.dispose();
  }

  static final String _routeName = 'WarehouseDialogRoute';

  @override
  Widget build(BuildContext context) {
    return Unfocus(
      child: Scaffold(
        body: SafeArea(
          child: Center(
            child: CustomScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              slivers: [
                const SliverBarImply(
                  title: 'Warehouses',
                ),
                SliverToBoxAdapter(
                  child: Center(
                    child: WindowsConstrainedLayout(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const SizedBox(height: 8),
                            ..._warehouses.asMap().entries.map(
                              (entry) {
                                final index = entry.key;
                                final warehouse = entry.value;
                                return _buildWarehouseCard(index, warehouse);
                              },
                            ),
                            // _buildUnitCard(_units[0]),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () async {
            final result = await openBlurredDialog<ProductWarehouseData?>(
              context,
              routeSettings: RouteSettings(name: _routeName),
              child: _DialogFormFields(
                warehouses: _warehouses,
              ),
            );

            // Add a small delay to ensure the dialog is fully dismissed before updating the state
            await Future.delayed(const Duration(milliseconds: 250));
            if (result != null) {
              setState(() {
                _warehouses.insert(0, result);
              });
            }
          },
          child: const Icon(Icons.add),
        ),
        bottomNavigationBar: BottomBarButton(
          text: const Text('Apply'),
          onPressed: () {
            context.pop(_warehouses);
          },
        ),
      ),
    );
  }

  Widget _buildWarehouseCard(int index, ProductWarehouseData currentWarehouse) {
    final ThemeData theme = Theme.of(context);
    return Card(
      elevation: 0,
      clipBehavior: Clip.antiAlias,
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        onTap: () async {
          final result = await openBlurredDialog<ProductWarehouseData?>(
            context,
            routeSettings: RouteSettings(name: _routeName),
            child: _DialogFormFields(
              warehouses: _warehouses,
              currentWarehouse: currentWarehouse,
              onDismiss: () {
                setState(() {
                  _warehouses.removeAt(index);
                });
              },
            ),
          );
          // Add a small delay to ensure the dialog is fully dismissed before updating the state
          await Future.delayed(const Duration(milliseconds: 250));
          if (result != null) {
            setState(() {
              _warehouses[index] = result;
            });
          }
        },
        title: Text(
          currentWarehouse.warehouse.name,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 6.0),
              child: Text(
                'Min: ${currentWarehouse.minLevel ?? 0}   Max: ${currentWarehouse.maxLevel ?? 0}',
              ),
            ),

            Wrap(
              spacing: 6,
              runSpacing: 4,
              children: [
                if (currentWarehouse.availableForOrder == true)
                  StatusBadge(
                    label: 'Order',
                    color: theme.colorScheme.primary,
                  ),
                if (currentWarehouse.availableForSale == true)
                  StatusBadge(
                    label: 'Sale',
                    color: theme.colorScheme.primary,
                  ),
                if (currentWarehouse.availableForPurchase == true)
                  StatusBadge(
                    label: 'Purchase',
                    color: theme.colorScheme.primary,
                  ),
                if (currentWarehouse.availableForReturn == true)
                  StatusBadge(
                    label: 'Return',
                    color: theme.colorScheme.primary,
                  ),
              ],
            ),
          ],
        ),
        isThreeLine: true,
      ),
    );
  }
}

class StatusBadge extends StatelessWidget {
  const StatusBadge({
    super.key,
    this.label,
    this.color,
    this.style,
    this.child,
    this.padding = const EdgeInsets.symmetric(
      horizontal: 8,
      vertical: 4,
    ),
    this.borderRadius = 6,
  });

  final String? label;
  final Color? color;
  final EdgeInsetsGeometry padding;
  final double borderRadius;
  final TextStyle? style;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: color ?? theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      child: Padding(
        padding: padding,
        child: label != null
            ? Text(
                label!,
                style:
                    style ??
                    theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.primary,
                      fontWeight: FontWeight.bold,
                    ),
              )
            : child,
      ),
    );
  }
}

class _DialogFormFields extends ConsumerStatefulWidget {
  const _DialogFormFields({
    this.currentWarehouse,
    required this.warehouses,
    this.onDismiss,
  });

  final ProductWarehouseData? currentWarehouse;
  final List<ProductWarehouseData>? warehouses;

  /// TODO REMOVE IT IF NOT NEEDED
  final void Function()? onDismiss;

  @override
  ConsumerState<_DialogFormFields> createState() => __DialogFormFieldsState();
}

class __DialogFormFieldsState extends ConsumerState<_DialogFormFields> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final FieldOptionController _warehouseController = FieldOptionController();
  final TextEditingController _minLevel = TextEditingController();
  final TextEditingController _maxLevel = TextEditingController();
  final ValueNotifier<bool> _availableForOrder = ValueNotifier<bool>(true);
  final ValueNotifier<bool> _availableForSale = ValueNotifier<bool>(true);
  final ValueNotifier<bool> _availableForPurchase = ValueNotifier<bool>(true);
  final ValueNotifier<bool> _availableForReturn = ValueNotifier<bool>(true);

  late final isCreate = widget.currentWarehouse == null;

  @override
  void initState() {
    if (!isCreate) {
      final current = widget.currentWarehouse!;
      _warehouseController.state = current.warehouse;
      _minLevel.text = current.maxLevel?.toString() ?? '';
      _maxLevel.text = current.maxLevel?.toString() ?? '';
      _availableForOrder.value = current.availableForOrder ?? true;
      _availableForSale.value = current.availableForSale ?? true;
      _availableForPurchase.value = current.availableForPurchase ?? true;
      _availableForReturn.value = current.availableForReturn ?? true;
    }
    super.initState();
  }

  @override
  void dispose() {
    _warehouseController.dispose();
    _minLevel.dispose();
    _maxLevel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return EntryDialog(
      dialogType: isCreate ? EntryDialogType.create : EntryDialogType.edit,
      title: isCreate ? "New Warehouse" : "Edit Warehouse",
      onConfirm: () {
        context.pop(
          ProductWarehouseData(
            warehouse: _warehouseController.state!,
            minLevel: num.tryParse(_minLevel.text.replaceAll(',', '')),
            maxLevel: num.tryParse(_maxLevel.text.replaceAll(',', '')),
            availableForOrder: _availableForOrder.value,
            availableForSale: _availableForSale.value,
            availableForPurchase: _availableForPurchase.value,
            availableForReturn: _availableForReturn.value,
          ),
        );
      },
      onDismiss: () {
        if (!isCreate) {
          widget.onDismiss?.call();
        }
        context.pop();
      },
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            WarehouseFieldPickerSheet(controller: _warehouseController),
            Row(
              mainAxisSize: MainAxisSize.min,
              spacing: 10,
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 6, 0, 8),
                    child: LabeledField(
                      label: 'Min level',
                      child: AutoTextField(
                        controller: _minLevel,
                        useClearAction: true,
                        decoration: const InputDecoration(
                          hintText: '0',
                        ),
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        inputFormatters: [decimalFormatter4Digits],
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(0, 6, 20, 8),
                    child: LabeledField(
                      label: 'Max level',
                      child: AutoTextField(
                        controller: _maxLevel,
                        useClearAction: true,
                        decoration: const InputDecoration(
                          hintText: '0',
                        ),
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        inputFormatters: [decimalFormatter4Digits],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SwitchField(
              title: const Text('Available for order'),
              value: _availableForOrder.value,
              onChanged: (value) {
                _availableForOrder.value = value;
              },
            ),
            SwitchField(
              title: const Text('Available for sale'),
              value: _availableForSale.value,
              onChanged: (value) {
                _availableForSale.value = value;
              },
            ),
            SwitchField(
              title: const Text('Available for purchase'),
              value: _availableForPurchase.value,
              onChanged: (value) {
                _availableForPurchase.value = value;
              },
            ),
            SwitchField(
              title: const Text('Available for return'),
              value: _availableForReturn.value,
              onChanged: (value) {
                _availableForReturn.value = value;
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _UniqueBarcodeValidator implements FieldValidator {
  final String? editingBarcode;
  final List<ProductBarcodeData?> barcodes;

  final String message;

  const _UniqueBarcodeValidator({
    required this.barcodes,
    this.editingBarcode,
    this.message = 'This barcode is already added',
  });

  @override
  String? validate(String? value) {
    if (value == null) {
      return null;
    }

    if (editingBarcode != null) {
      // При редактировании исключаем сам редактируемый объект (не по unit.id, а по самому объекту)
      final otherUnits = barcodes.where((item) {
        return item != null &&
            item.barcode != editingBarcode; // Исключаем именно этот объект
      }).toList();

      // Проверяем, есть ли среди других элементов unit с таким же id
      final hasDuplicate = otherUnits.any(
        (item) => item?.barcode == value,
      );

      if (hasDuplicate) {
        return message;
      }
    } else {
      // При добавлении проверяем все элементы списка
      final hasDuplicate = barcodes.any((item) => item?.barcode == value);

      if (hasDuplicate) {
        return message;
      }
    }

    return null;
  }
}

class WarehouseFieldPickerSheet extends StatelessWidget {
  const WarehouseFieldPickerSheet({
    super.key,
    required this.controller,
    this.label,
    this.disableIds,
    this.warehouseType,
  });

  final FieldOptionController controller;
  final List<String?>? disableIds;
  final String? label;
  final WarehouseType? warehouseType;

  @override
  Widget build(BuildContext context) {
    return ModalRadioPickerField(
      controller,
      labelText: 'Warehouse',
      routeName: 'WarehouseSheetRoute',
      validator: ValueValidator.combine([
        RequiredValidator.localized(context),
      ]),
      itemCountListenable: (ref, query) {
        final notifier = ref.watch(
          getWarehousesProvider((
            page: 0,
            query: query,
          ), filterByType: warehouseType),
        );
        return notifier.whenData(
          (data) => data.pagination.totalElements,
        );
      },
      pageListenable: (ref, page, query) {
        return ref.watch(
          getWarehousesProvider((
            page: page,
            query: query,
          ), filterByType: warehouseType),
        );
      },
      itemBuilder: (context, ref, item) {
        final isDisabled = disableIds != null && disableIds!.contains(item.id);
        return ListTile(
          enabled: !isDisabled,
          title: Text(item.name),
          trailing: CheckCircleIndicator(
            isSelected: controller.state?.id == item.id,
          ),
          onTap: isDisabled
              ? null
              : () {
                  context.pop(
                    NameRef(
                      id: item.id,
                      name: item.name,
                    ),
                  );
                },
        );
      },
    );
  }
}
