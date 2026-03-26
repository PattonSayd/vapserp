import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_library/ui_library.dart';
import 'package:vaps_erp/core/extensions/iterable_extension.dart';
import 'package:vaps_erp/core/extensions/widget_ref_extension.dart';
import 'package:vaps_erp/core/utils/validation/required_validator.dart';
import 'package:vaps_erp/core/utils/validation/value_validator.dart';
import 'package:vaps_erp/features/barcodes/domain/barcode.dart';
import 'package:vaps_erp/features/barcodes/presentation/barcode_definition_screen.dart';
import 'package:vaps_erp/features/barcodes/presentation/providers/barcodes_provider.dart';
import 'package:vaps_erp/features/product_definitions/domain/product_barcode_data.dart';
import 'package:vaps_erp/features/product_definitions/domain/product_unit_data.dart';
import 'package:vaps_erp/features/product_definitions/presentation/product_definition_screen.dart';
import 'package:vaps_erp/features/shared/appbar/modal_appbar.dart';
import 'package:vaps_erp/features/shared/check_circle_indocator.dart';
import 'package:vaps_erp/features/shared/controllers/enum_editing_controller.dart';
import 'package:vaps_erp/features/shared/sliver_bar_imply.dart';
import 'package:vaps_erp/features/shared/popups/entry_popup.dart';

@RoutePage()
class ProductBarcodesDefScreen extends StatefulWidget {
  const ProductBarcodesDefScreen({
    super.key,
    this.barcodes,
    required this.units,
  });

  final List<ProductBarcodeData>? barcodes;
  final List<ProductUnitData> units;

  @override
  State<ProductBarcodesDefScreen> createState() =>
      _ProductBarcodesDefScreenState();
}

class _ProductBarcodesDefScreenState extends State<ProductBarcodesDefScreen> {
  final List<ProductBarcodeData> _barcodes = <ProductBarcodeData>[];

  @override
  void initState() {
    super.initState();
    if (widget.barcodes != null) {
      _barcodes.addAll(widget.barcodes!);
    }
  }

  @override
  void dispose() {
    super.dispose();
  }

  static final String _routeName = 'BarcodeDialogRoute';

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
                  title: 'Barcodes',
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
                            ..._barcodes.asMap().entries.map(
                              (entry) {
                                final index = entry.key;
                                final barcode = entry.value;
                                return _buildBarcodeCard(index, barcode);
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
            final result = await openBlurredDialog<ProductBarcodeData?>(
              context,
              routeSettings: RouteSettings(name: _routeName),
              child: _DialogFormFields(
                barcodes: _barcodes,
                units: widget.units,
              ),
            );

            // Add a small delay to ensure the dialog is fully dismissed before updating the state
            await Future.delayed(const Duration(milliseconds: 250));
            if (result != null) {
              setState(() {
                _barcodes.insert(0, result);
              });
            }
          },
          child: const Icon(Icons.add),
        ),
        bottomNavigationBar: BottomBarButton(
          text: const Text('Apply'),
          onPressed: () {
            context.pop(_barcodes);
          },
        ),
      ),
    );
  }

  Widget _buildBarcodeCard(int index, ProductBarcodeData currentBarcode) {
    return Card(
      elevation: 0,
      clipBehavior: Clip.antiAlias,
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        onTap: () async {
          final result = await openBlurredDialog<ProductBarcodeData?>(
            context,
            routeSettings: RouteSettings(name: _routeName),
            child: _DialogFormFields(
              barcodes: _barcodes,
              currentBarcode: currentBarcode,
              units: widget.units,
              onDismiss: () {
                setState(() {
                  _barcodes.removeAt(index);
                });
              },
            ),
          );
          // Add a small delay to ensure the dialog is fully dismissed before updating the state
          await Future.delayed(const Duration(milliseconds: 250));
          if (result != null) {
            setState(() {
              _barcodes[index] = result;
            });
          }
        },
        title: Text(
          currentBarcode.barcode,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 2.0),
          child: Text(
            [
              (currentBarcode.barcodeType.name.toUpperCase()),
              currentBarcode.unitId.name,
              if (currentBarcode.colorId != null)
                'Color: ${currentBarcode.colorId!.name}',
              if (currentBarcode.sizeId != null)
                'Size: ${currentBarcode.sizeId!.name}',
            ].joinSeparator(),
          ),
        ),
      ),
    );
  }
}

class _DialogFormFields extends ConsumerStatefulWidget {
  const _DialogFormFields({
    this.currentBarcode,
    required this.barcodes,
    required this.units,
    this.onDismiss,
  });

  final ProductBarcodeData? currentBarcode;
  final List<ProductBarcodeData>? barcodes;
  final List<ProductUnitData>? units;
  final void Function()? onDismiss;

  @override
  ConsumerState<_DialogFormFields> createState() => __DialogFormFieldsState();
}

class __DialogFormFieldsState extends ConsumerState<_DialogFormFields> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _barcodeController = TextEditingController();
  late final EnumEditingController<BarcodeType> _barcodeTypeController;
  final FieldOptionController _unitController = FieldOptionController();
  final FieldOptionController _colorController = FieldOptionController();
  final FieldOptionController _sizeController = FieldOptionController();

  late final isCreate = widget.currentBarcode == null;

  final ValueNotifier<bool> _hasBarcode = ValueNotifier<bool>(false);

  @override
  void initState() {
    _barcodeTypeController = EnumEditingController<BarcodeType>(
      initialValue: widget.currentBarcode?.barcodeType ?? BarcodeType.ean13,
      textFormat: (type) => type.name.toUpperCase(),
    );
    if (!isCreate) {
      final current = widget.currentBarcode!;
      _barcodeController.text = current.barcode;
      _unitController.state = current.unitId;
      _colorController.state = current.colorId;
      _sizeController.state = current.sizeId;
    }
    super.initState();
  }

  @override
  void dispose() {
    _barcodeController.dispose();
    _barcodeTypeController.dispose();
    _unitController.dispose();
    _colorController.dispose();
    _sizeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ref.easyListen(
      hasStockBarcodeLazyProvider,
      whenData: (hasBarcode) {
        _hasBarcode.value = hasBarcode ?? false;
        if (hasBarcode == false) {
          context.pop(
            ProductBarcodeData(
              barcode: _barcodeController.text,
              barcodeType: _barcodeTypeController.getEnum!,
              unitId: _unitController.state!,
              colorId: _colorController.state,
              sizeId: _sizeController.state,
            ),
          );
        }
      },
    );

    return EntryDialog(
      dialogType: isCreate ? EntryDialogType.create : EntryDialogType.edit,
      title: isCreate ? "New Barcode" : "Edit Barcode",
      onConfirm: () {
        if (_formKey.currentState?.validate() ?? false) {
          ref
              .read(hasStockBarcodeLazyProvider.notifier)
              .hasBarcode(_barcodeController.text);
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
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
              child: LabeledField(
                label: 'Barcode',
                child: ValueListenableBuilder<bool>(
                  valueListenable: _hasBarcode,
                  builder: (context, value, child) {
                    return AutoTextField(
                      controller: _barcodeController,
                      useClearAction: true,
                      forceErrorText: value
                          ? 'This barcode is already used in stock'
                          : null,
                      decoration: const InputDecoration(
                        hintText: 'Enter barcode',
                      ),
                      validator: ValueValidator.combine([
                        RequiredValidator.localized(context),
                        RuleValidator(
                          onChange: (value) {
                            if (value == widget.currentBarcode?.barcode) {
                              return false;
                            }

                            final exists = widget.barcodes?.any(
                              (e) => e.barcode == value,
                            );

                            return exists == true;
                          },
                        ),
                        // _UniqueBarcodeValidator(
                        //   editingBarcode: widget.currentBarcode?.barcode,
                        //   barcodes: widget.barcodes ?? [],
                        // ),
                      ]),
                    );
                  },
                ),
              ),
            ),
            BarcodeTypeField(
              controller: _barcodeTypeController,
            ),
            _UnitsField(
              controller: _unitController,
              units: widget.units!,
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              spacing: 10,
              children: [
                Expanded(
                  child: ColorSelectionField(
                    controller: _colorController,
                  ),
                ),
                Expanded(
                  child: SizeSelectionField(
                    controller: _sizeController,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _UnitsField extends StatelessWidget {
  const _UnitsField({
    required this.controller,
    required this.units,
  });

  final FieldOptionController controller;
  final List<ProductUnitData> units;

  void onSelection(BuildContext context) async {
    openModalSelection<ProductUnitData>(
      context: context,
      isScrollControlled: true,
      builder: (context) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ModalAppBar(
            title: 'Select Unit',
            onClose: () => context.pop(),
          ),
          const Divider(height: 0),
          Flexible(
            child: ListView.separated(
              padding: EdgeInsets.only(
                bottom: MediaQuery.viewPaddingOf(context).bottom,
              ),
              itemCount: units.length,
              shrinkWrap: true,
              separatorBuilder: (_, __) => const Divider(height: 0),
              itemBuilder: (context, index) {
                final item = units[index];
                // final name = item.name.toUpperCase();
                return ListTile(
                  title: Text(item.unit!.name),
                  trailing: CheckCircleIndicator(
                    isSelected: controller.text == item.unit!.name,
                  ),
                  onTap: () {
                    context.pop(item);
                  },
                );
              },
            ),
          ),
        ],
      ),

      onSelection: (selected) => controller.state = selected.unit,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 6, 20, 8),
      child: LabeledField(
        label: 'Unit',
        child: GestureDetector(
          onTap: () => onSelection(context),
          child: AutoTextField(
            controller: controller,
            ignorePointers: true,
            validator: ValueValidator.combine([
              RequiredValidator.localized(context),
            ]),
            decoration: const InputDecoration(
              hintText: 'Select Unit',
              suffixIcon: Icon(Icons.arrow_drop_down),
            ),
          ),
        ),
      ),
    );
  }
}

// TODO: Заменить проверки unit и тп на этот валидатор
class RuleValidator implements FieldValidator {
  final bool Function(String value) onChange;
  final String message;

  const RuleValidator({
    required this.onChange,
    this.message = 'This barcode is already added',
  });

  @override
  String? validate(String? value) {
    if (value == null) {
      return null;
    }

    final hasError = onChange.call(value);

    if (hasError) {
      return message;
    }

    return null;
  }
}
