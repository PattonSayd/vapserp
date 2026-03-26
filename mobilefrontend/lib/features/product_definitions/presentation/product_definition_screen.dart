import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_library/ui_library.dart';
import 'package:vaps_erp/app/router/app_router.gr.dart';
import 'package:vaps_erp/core/extensions/widget_ref_extension.dart';
import 'package:vaps_erp/core/utils/validation/required_validator.dart';
import 'package:vaps_erp/core/utils/validation/value_validator.dart';
import 'package:vaps_erp/features/product_definitions/data/dtos/product_definitions_request.dart';
import 'package:vaps_erp/features/product_definitions/domain/product_barcode_data.dart';
import 'package:vaps_erp/features/product_definitions/domain/product_currency_data.dart';
import 'package:vaps_erp/features/product_definitions/domain/product_groups_data.dart';
import 'package:vaps_erp/features/product_definitions/domain/product_parameters_data.dart';
import 'package:vaps_erp/features/product_definitions/domain/product_type.dart';
import 'package:vaps_erp/features/product_definitions/domain/product_unit_data.dart';
import 'package:vaps_erp/features/product_definitions/domain/product_warehouse_data.dart';
import 'package:vaps_erp/features/products/presentation/products_provider.dart';
import 'package:vaps_erp/features/shared/appbar/modal_appbar.dart';
import 'package:vaps_erp/features/shared/check_circle_indocator.dart';
import 'package:vaps_erp/features/shared/controllers/enum_editing_controller.dart';
import 'package:vaps_erp/features/shared/sliver_bar_imply.dart';
import 'package:vaps_erp/features/shared/popups/entry_popup.dart';

@RoutePage()
class ProductDefinitionScreen extends ConsumerStatefulWidget {
  const ProductDefinitionScreen({super.key});

  @override
  ConsumerState<ProductDefinitionScreen> createState() =>
      _ProductDefinitionScreenState();
}

class _ProductDefinitionScreenState
    extends ConsumerState<ProductDefinitionScreen> {
  final TextEditingController _productCodeController = TextEditingController();
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _shortNameController = TextEditingController();
  final TextEditingController _foreignController = TextEditingController();
  late final EnumEditingController<ProductType> _productTypeController;

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  ProductGroupsData? _groups;
  ProductParametersData? _parameters;
  List<ProductUnitData>? _units;
  List<ProductBarcodeData>? _barcodes;
  List<ProductWarehouseData>? _warehouses;
  List<ProductPriceData>? _prices;

  @override
  void initState() {
    super.initState();
    _productTypeController = EnumEditingController<ProductType>(
      initialValue: ProductType.invoiceProduct,
      textFormat: (value) => value.localize(context),
    );
  }

  @override
  void dispose() {
    super.dispose();
    _productCodeController.dispose();
    _fullNameController.dispose();
    _shortNameController.dispose();
    _foreignController.dispose();
    _productTypeController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    ref.easyListen(
      productDefinitionControllerProvider,
      whenData: (data) {
        context.pop();
      },
    );

    return Unfocus(
      child: Scaffold(
        body: SafeArea(
          child: Center(
            child: CustomScrollView(
              slivers: [
                const SliverBarImply(
                  title: 'Product Definition',
                ),
                SliverToBoxAdapter(
                  child: Center(
                    child: WindowsConstrainedLayout(
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const SizedBox(height: 8),
                            _buildImagePicker(theme),
                            const SizedBox(height: 16),
                            StringTextField(
                              _productCodeController,
                              labelText: 'Enter product code',
                              validator: ValueValidator.combine([
                                RequiredValidator.localized(context),
                              ]),
                            ),
                            StringTextField(
                              _fullNameController,
                              labelText: 'Enter full name',
                              validator: ValueValidator.combine([
                                RequiredValidator.localized(context),
                              ]),
                            ),
                            StringTextField(
                              _shortNameController,
                              labelText: 'Enter short name',
                            ),
                            StringTextField(
                              _foreignController,
                              labelText: 'Enter foreign name',
                            ),
                            _ProductTypeField(
                              _productTypeController,
                            ),
                            const SizedBox(height: 16),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                              ),
                              child: Text(
                                'Details',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                  color: theme.colorScheme.onSurface,
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            ListTile(
                              leading: const Icon(Icons.category_outlined),
                              title: const Text('Group Definitions'),
                              trailing: const Icon(
                                Icons.arrow_right_alt_outlined,
                              ),
                              onTap: () async {
                                final result = await context
                                    .pushRoute<ProductGroupsData?>(
                                      ProductGroupsDefRoute(
                                        data: _groups,
                                      ),
                                    );

                                if (result != null) {
                                  _groups = result;
                                }
                              },
                            ),
                            ListTile(
                              leading: const Icon(
                                Icons.settings_sharp,
                              ),
                              title: const Text('Parameters'),
                              trailing: const Icon(
                                Icons.arrow_right_alt_outlined,
                              ),
                              onTap: () async {
                                final result = await context
                                    .pushRoute<ProductParametersData?>(
                                      ProductParametersDefRoute(
                                        data: _parameters,
                                      ),
                                    );

                                if (result != null) {
                                  _parameters = result;
                                }
                              },
                            ),
                            ListTile(
                              leading: const Icon(
                                Icons.straighten_outlined,
                              ),
                              title: const Text('Units'),
                              trailing: const Icon(
                                Icons.arrow_right_alt_outlined,
                              ),
                              onTap: () async {
                                final result = await context
                                    .pushRoute<List<ProductUnitData>?>(
                                      ProductUnitsDefRoute(
                                        units: _units,
                                      ),
                                    );

                                if (result != null) {
                                  _units = result;
                                }
                              },
                            ),
                            ListTile(
                              leading: const Icon(
                                Icons.qr_code_outlined,
                              ),
                              title: const Text('Barcodes'),
                              trailing: const Icon(
                                Icons.arrow_right_alt_outlined,
                              ),
                              onTap: () async {
                                if (_units == null) {
                                  openBlurredDialog(
                                    context,
                                    child: AlertDialog(
                                      title: const Text('No Units Defined'),
                                      content: const Text(
                                        'Please define product units before adding barcodes.',
                                      ),
                                      actions: [
                                        TextButton(
                                          onPressed: () async {
                                            // Close the dialog before navigating
                                            context.pop();
                                            final result = await context
                                                .pushRoute<
                                                  List<ProductUnitData>?
                                                >(
                                                  ProductUnitsDefRoute(
                                                    units: _units,
                                                  ),
                                                );

                                            if (result != null) {
                                              _units = result;
                                            }
                                          },
                                          child: const Text('Add Units'),
                                        ),
                                        TextButton(
                                          onPressed: () => context.pop(),
                                          child: const Text('OK'),
                                        ),
                                      ],
                                    ),
                                  );
                                } else {
                                  final result = await context
                                      .pushRoute<List<ProductBarcodeData>?>(
                                        ProductBarcodesDefRoute(
                                          barcodes: _barcodes,
                                          units: _units!,
                                        ),
                                      );

                                  if (result != null) {
                                    _barcodes = result;
                                  }
                                }
                              },
                            ),
                            ListTile(
                              leading: const Icon(
                                Icons.price_change_outlined,
                              ),
                              title: const Text('Prices'),
                              trailing: const Icon(
                                Icons.arrow_right_alt_outlined,
                              ),
                              onTap: () async {
                                final result = await context
                                    .pushRoute<List<ProductPriceData>?>(
                                      ProductPricesDefRoute(
                                        prices: _prices,
                                      ),
                                    );

                                if (result != null) {
                                  _prices = result;
                                }
                              },
                            ),
                            ListTile(
                              leading: const Icon(
                                Icons.warehouse_outlined,
                              ),
                              title: const Text('Warehouses'),
                              trailing: const Icon(
                                Icons.arrow_right_alt_outlined,
                              ),
                              onTap: () async {
                                final result = await context
                                    .pushRoute<List<ProductWarehouseData>?>(
                                      ProductWarehousesDefRoute(
                                        warehouses: _warehouses,
                                      ),
                                    );

                                if (result != null) {
                                  _warehouses = result;
                                }
                              },
                            ),
                            ListTile(
                              leading: const Icon(
                                Icons.image_outlined,
                              ),
                              title: const Text('Images'),
                              trailing: const Icon(
                                Icons.arrow_right_alt_outlined,
                              ),
                              onTap: () {
                                // Action when tapped
                              },
                            ),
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
        bottomNavigationBar: BottomBarButton(
          text: const Text('Save'),
          onPressed: () {
            if (_units == null) {
              openBlurredDialog(
                context,
                child: AlertDialog(
                  title: const Text('No Units Defined'),
                  content: const Text(
                    'Please define product units before adding barcodes.',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () async {
                        // Close the dialog before navigating
                        context.pop();
                        final result = await context
                            .pushRoute<List<ProductUnitData>?>(
                              ProductUnitsDefRoute(
                                units: _units,
                              ),
                            );

                        if (result != null) {
                          _units = result;
                        }
                      },
                      child: const Text('Add Units'),
                    ),
                    TextButton(
                      onPressed: () => context.pop(),
                      child: const Text('OK'),
                    ),
                  ],
                ),
              );
              return;
            }

            if (_formKey.currentState!.validate()) {
              ref
                  .read(productDefinitionControllerProvider.notifier)
                  .create(
                    ProductDefinitionsRequest(
                      name: _fullNameController.text,
                      code: _productCodeController.text,
                      type: _productTypeController.getEnum!.code,
                      stockUnits: _units!,
                      shortName: _shortNameController.text.isEmpty
                          ? null
                          : _shortNameController.text,
                      foreignName: _foreignController.text.isEmpty
                          ? null
                          : _foreignController.text,
                      mainGroupId: _groups?.mainGroup?.id,
                      subGroupId: _groups?.subGroup?.id,
                      manufacturerId: _groups?.manufacturer?.id,
                      categoryId: _groups?.category?.id,
                      // colorGroupId: _parameters.?.,
                      // sizeGroupId: _parameters?.sizeGroup?.id,
                      brandId: _groups?.brand?.id,
                      taxId: _parameters?.tax.id,
                      shelfId: _groups?.shelf?.id,
                      // eTaxId: _parameters?.eTax?.id,
                      canBelowZero: _parameters?.canBelowZero,
                      weightProduct: _parameters?.weightProduct,
                      serialNumberTracking: _parameters?.serialNumberTracking,
                      trackingPartialNumber: _parameters?.trackingPartialNumber,
                      trackingByColor: _parameters?.trackingByColor,
                      trackingBySize: _parameters?.trackingBySize,
                      availableForOrder: _parameters?.availableForOrder,
                      availableForSale: _parameters?.availableForSale,
                      availableForPurchase: _parameters?.availableForPurchase,
                      availableForReturn: _parameters?.availableForReturn,
                      oddOnly: _parameters?.oddOnly,
                      useExpiredDate: _parameters?.useExpiredDate,
                      margin: _parameters?.margin,
                      minLevel: _parameters?.minLevel,
                      maxLevel: _parameters?.maxLevel,
                      isDisabled: _parameters?.isDisabled,
                      barcodes: _barcodes,
                      warehouses: _warehouses,
                      prices: _prices,
                    ),
                  );
            }
          },
        ),
      ),
    );
  }

  Widget _buildImagePicker(ThemeData theme) {
    return GestureDetector(
      onTap: () {},
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: SizedBox(
          height: 150,
          width: double.infinity,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: theme.colorScheme.surfaceBright,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.add_a_photo_outlined,
                  color: theme.colorScheme.onSurfaceVariant,
                  size: 40,
                ),
                const SizedBox(height: 8),
                Text(
                  'Add Product Image',
                  style: TextStyle(color: theme.colorScheme.onSurfaceVariant),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class BottomBarButton extends StatelessWidget {
  const BottomBarButton({
    super.key,
    required this.text,
    this.onPressed,
  });

  final Widget text;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return DecoratedBox(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        border: Border(
          top: BorderSide(
            color: theme.dividerColor,
            width: 1,
          ),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
          child: SizedBox(
            width: double.infinity,
            height: 52,
            child: FilledButton(
              onPressed: onPressed,
              child: text,
            ),
          ),
        ),
      ),
    );
  }
}

class StringTextField extends StatelessWidget {
  const StringTextField(
    this.controller, {
    super.key,
    this.labelText,
    this.validator,
    this.inputFormatters,
  });

  final TextEditingController controller;
  final String? labelText;
  final String? Function(String?)? validator;
  final List<TextInputFormatter>? inputFormatters;

  @override
  Widget build(BuildContext context) {
    return AutoTextField(
      controller: controller,
      useClearAction: true,
      inputFormatters: inputFormatters,
      decoration: InputDecoration(
        labelText: labelText,
      ),
      validator: validator,
    );
  }
}

class _ProductTypeField extends StatelessWidget {
  const _ProductTypeField(this.controller);

  final EnumEditingController<ProductType> controller;

  void onSelection(BuildContext context) async {
    openModalSelection<ProductType>(
      context: context,
      selectionDelay: const Duration(milliseconds: 300),
      isScrollControlled: true,
      builder: (context) => EnumSelectionList<ProductType>(
        values: ProductType.values,
        controller: controller,
        title: 'Select Product Type',
        displayNameBuilder: (e) => e.localize(context),
      ),

      onSelection: (selected) => controller.setEnum = selected,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
      child: LabeledField(
        label: 'Product type',
        child: GestureDetector(
          onTap: () => onSelection(context),
          child: AutoTextField(
            controller: controller,
            ignorePointers: true,
            decoration: const InputDecoration(
              hintText: 'Select product type',
              suffixIcon: Icon(Icons.arrow_drop_down),
            ),
          ),
        ),
      ),
    );
  }
}

class EnumSelectionList<T extends Enum> extends StatelessWidget {
  const EnumSelectionList({
    super.key,
    required this.values,
    required this.controller,
    required this.title,
    required this.displayNameBuilder,
  });

  final List<T> values;
  final EnumEditingController<T> controller;
  final String title;
  final String Function(T) displayNameBuilder;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ModalAppBar(
          title: title,
          onClose: () => context.pop(),
        ),
        const Divider(height: 0),
        Flexible(
          child: ListView.separated(
            padding: EdgeInsets.only(
              bottom: MediaQuery.viewPaddingOf(context).bottom,
            ),
            itemCount: values.length,
            shrinkWrap: true,
            separatorBuilder: (_, __) => const Divider(height: 0),
            itemBuilder: (context, index) {
              final item = values[index];
              final name = displayNameBuilder(item);
              return ListTile(
                title: Text(name),
                trailing: CheckCircleIndicator(
                  isSelected: controller.getEnum?.index == item.index,
                ),
                onTap: () => context.pop(item),
              );
            },
          ),
        ),
      ],
    );
  }
}
