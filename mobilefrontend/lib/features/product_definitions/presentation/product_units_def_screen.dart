import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_library/ui_library.dart';
import 'package:vaps_erp/core/extensions/iterable_extension.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/utils/validation/required_validator.dart';
import 'package:vaps_erp/core/utils/validation/value_validator.dart';
import 'package:vaps_erp/features/product_definitions/domain/product_unit_data.dart';
import 'package:vaps_erp/features/product_definitions/presentation/product_definition_screen.dart';
import 'package:vaps_erp/features/product_definitions/presentation/product_groups_def_screen.dart';
import 'package:vaps_erp/features/shared/check_circle_indocator.dart';
import 'package:vaps_erp/features/shared/controllers/enum_editing_controller.dart';
import 'package:vaps_erp/features/shared/sliver_bar_imply.dart';
import 'package:vaps_erp/features/shared/popups/entry_popup.dart';
import 'package:vaps_erp/features/units/presentation/units_provider.dart';

import '../../units/domain/unit.dart';

@RoutePage()
class ProductUnitsDefScreen extends StatefulWidget {
  const ProductUnitsDefScreen({super.key, this.units});

  final List<ProductUnitData>? units;

  @override
  State<ProductUnitsDefScreen> createState() => _ProductUnitsDefScreenState();
}

class _ProductUnitsDefScreenState extends State<ProductUnitsDefScreen> {
  final List<ProductUnitData> _productUnitData = <ProductUnitData>[];

  @override
  void initState() {
    super.initState();
    if (widget.units != null) {
      _productUnitData.addAll(widget.units!);
    }
  }

  @override
  void dispose() {
    super.dispose();
  }

  static final String _routeName = 'UnitDialogRoute';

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
                  title: 'Units',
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
                            ..._productUnitData.asMap().entries.map(
                              (entry) {
                                final index = entry.key;
                                final unit = entry.value;
                                return _buildUnitCard(index, unit);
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
            final result = await openBlurredDialog<ProductUnitData?>(
              context,
              routeSettings: RouteSettings(name: _routeName),
              child: _DialogFormFields(units: _productUnitData),
            );

            // Add a small delay to ensure the dialog is fully dismissed before updating the state
            await Future.delayed(const Duration(milliseconds: 250));
            if (result != null) {
              setState(() {
                if (_productUnitData.isEmpty) {
                  _productUnitData.add(result.copyWith(mainUnit: true));
                } else {
                  _productUnitData.insert(1, result);
                }
              });
            }
          },
          child: const Icon(Icons.add),
        ),
        bottomNavigationBar: BottomBarButton(
          text: const Text('Apply'),
          onPressed: () {
            context.pop(_productUnitData);
          },
        ),
      ),
    );
  }

  Widget _buildUnitCard(int index, ProductUnitData unit) {
    final ThemeData theme = Theme.of(context);
    return Card(
      elevation: 0,
      clipBehavior: Clip.antiAlias,
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        onTap: () async {
          final result = await openBlurredDialog<ProductUnitData?>(
            context,
            routeSettings: RouteSettings(name: _routeName),
            child: _DialogFormFields(
              data: unit,
              units: _productUnitData,
              onDismiss: () {
                setState(() {
                  _productUnitData.removeAt(index);
                });
              },
            ),
          );
          // Add a small delay to ensure the dialog is fully dismissed before updating the state
          await Future.delayed(const Duration(milliseconds: 250));
          if (result != null) {
            setState(() {
              _productUnitData[index] = index == 0
                  ? result.copyWith(mainUnit: true)
                  : result;
            });
          }
        },
        title: Text(
          unit.unitCode,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 2.0),
          child: Text(
            [
              unit.coefficient != null
                  ? 'Coefficient: ${unit.coefficient}'
                  : null,
              'Capacity: ${unit.capacity ?? 0}',
              'Gross: ${unit.grossWeight ?? 0}',
              'Net: ${unit.netWeight ?? 0}',
            ].joinSeparator(),
          ),
        ),
        trailing: index == 0
            ? Badge(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                label: const Text('Main'),
                backgroundColor: theme.colorScheme.primary,
              )
            : null,
      ),
    );
  }
}

class _DialogFormFields extends StatefulWidget {
  const _DialogFormFields({this.data, required this.units, this.onDismiss});

  final ProductUnitData? data;
  final List<ProductUnitData?> units;
  final void Function()? onDismiss;

  @override
  State<_DialogFormFields> createState() => __DialogFormFieldsState();
}

class __DialogFormFieldsState extends State<_DialogFormFields> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final FieldOptionController _unitController = FieldOptionController();
  final TextEditingController _coefficentController = TextEditingController();
  final TextEditingController _netWeightController = TextEditingController();
  final TextEditingController _grossWeightController = TextEditingController();
  final TextEditingController _capacityController = TextEditingController();

  late final isCreate = widget.data == null;

  @override
  void initState() {
    if (!isCreate) {
      _unitController.state = widget.data!.unit;
      _coefficentController.text = widget.data!.coefficient?.toString() ?? '';
      _netWeightController.text = widget.data!.netWeight?.toString() ?? '';
      _grossWeightController.text = widget.data!.grossWeight?.toString() ?? '';
      _capacityController.text = widget.data!.capacity?.toString() ?? '';
    }
    super.initState();
  }

  @override
  void dispose() {
    _unitController.dispose();
    _coefficentController.dispose();
    _netWeightController.dispose();
    _grossWeightController.dispose();
    _capacityController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return EntryDialog(
      dialogType: isCreate ? EntryDialogType.create : EntryDialogType.edit,
      title: isCreate ? "New Unit" : "Edit Unit",
      onConfirm: () {
        if (_formKey.currentState?.validate() ?? false) {
          context.pop(
            ProductUnitData(
              unit: _unitController.state,
              unitCode: _unitController.text,
              // TODO
              /// перенести парсинг в модель fromEntity как в [ProductPriceData.fromEntity]
              /// сделать: [num.tryParse]
              coefficient: double.tryParse(_coefficentController.text),
              netWeight: double.tryParse(_netWeightController.text),
              grossWeight: double.tryParse(_grossWeightController.text),
              capacity: double.tryParse(_capacityController.text),
              // TODO протестить, и удалить это поле если не нужно
              mainUnit: false,
            ),
          );
        }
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
            _buildUnitField(),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
              child: LabeledField(
                label: 'Coefficent',
                child: AutoTextField(
                  controller: _coefficentController,
                  useClearAction: true,
                  decoration: const InputDecoration(
                    hintText: 'Default is 1',
                  ),
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  inputFormatters: [
                    decimalFormatter4Digits,
                  ],
                ),
              ),
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              spacing: 10,
              children: [
                Expanded(
                  child: Padding(
                    // TODO сделать отступы в LabeledField
                    padding: const EdgeInsets.fromLTRB(16, 6, 0, 8),
                    child: LabeledField(
                      label: 'Weight(Net)',
                      child: AutoTextField(
                        controller: _netWeightController,
                        useClearAction: true,
                        decoration: const InputDecoration(
                          hintText: 'Default is 0',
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
                    padding: const EdgeInsets.fromLTRB(0, 6, 16, 8),
                    child: LabeledField(
                      label: 'Weight(Gross)',
                      child: AutoTextField(
                        controller: _grossWeightController,
                        useClearAction: true,
                        decoration: const InputDecoration(
                          hintText: 'Default is 0',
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
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
              child: LabeledField(
                label: 'Capacity',
                child: AutoTextField(
                  controller: _capacityController,
                  useClearAction: true,
                  decoration: const InputDecoration(
                    hintText: 'Default is 0',
                  ),
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  inputFormatters: [decimalFormatter4Digits],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  ModalRadioPickerField<Unit> _buildUnitField() => ModalRadioPickerField(
    _unitController,
    labelText: 'Unit',
    routeName: 'UnitSheetRoute',
    validator: ValueValidator.combine([
      RequiredValidator.localized(context),
      _UniqueUnitValidator(
        unitsGetter: () => widget.units,
        currentEditingItemGetter: () => widget.data,
        currentUnitGetter: () => _unitController.state,
        isEdit: !isCreate,
      ),
    ]),
    itemCountListenable: (ref, query) {
      return ref
          .watch(
            getUnitsProvider((
              page: 0,
              query: query,
            )),
          )
          .whenData(
            (data) => data.pagination.totalElements,
          );
    },
    pageListenable: (ref, page, query) {
      return ref.watch(
        getUnitsProvider((
          page: page,
          query: query,
        )),
      );
    },
    itemBuilder: (context, ref, item) {
      return ListTile(
        title: Text(item.code),
        trailing: CheckCircleIndicator(
          isSelected: _unitController.text == item.code,
        ),
        onTap: () {
          context.pop(
            NameRef(
              id: item.id,
              name: item.code,
            ),
          );
        },
      );
    },
  );
}

class _UniqueUnitValidator implements FieldValidator {
  final ValueGetter<List<ProductUnitData?>> unitsGetter;
  final ValueGetter<NameRef?> currentUnitGetter;
  final ValueGetter<ProductUnitData?> currentEditingItemGetter;
  final bool isEdit;
  final String message;

  const _UniqueUnitValidator({
    required this.unitsGetter,
    required this.currentUnitGetter,
    required this.currentEditingItemGetter,
    this.isEdit = false,
    this.message = 'This unit is already added',
  });

  @override
  String? validate(String? value) {
    final units = unitsGetter();
    final current = currentUnitGetter();

    if (current == null) {
      return null;
    }

    if (isEdit) {
      final currentEditingItem = currentEditingItemGetter();

      // При редактировании исключаем сам редактируемый объект (не по unit.id, а по самому объекту)
      final otherUnits = units.where((unit) {
        return unit != null &&
            unit != currentEditingItem; // Исключаем именно этот объект
      }).toList();

      // Проверяем, есть ли среди других элементов unit с таким же id
      final hasDuplicate = otherUnits.any(
        (unit) => unit?.unit?.id == current.id,
      );

      if (hasDuplicate) {
        return message;
      }
    } else {
      // При добавлении проверяем все элементы списка
      final hasDuplicate = units.any((unit) => unit?.unit?.id == current.id);

      if (hasDuplicate) {
        return message;
      }
    }

    return null;
  }
}
