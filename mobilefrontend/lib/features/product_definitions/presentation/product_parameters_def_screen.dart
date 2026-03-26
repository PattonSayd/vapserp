import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_library/ui_library.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/utils/validation/required_validator.dart';
import 'package:vaps_erp/core/utils/validation/value_validator.dart';
import 'package:vaps_erp/features/colors/presentation/color_groups/get_color_groups_provider.dart';
import 'package:vaps_erp/features/definition_cards/presentation/sizes/get_size_groups_provider.dart';
import 'package:vaps_erp/features/prices/presentation/price_type_definitions_screen.dart';
import 'package:vaps_erp/features/product_definitions/domain/product_parameters_data.dart';
import 'package:vaps_erp/features/product_definitions/presentation/product_definition_screen.dart';
import 'package:vaps_erp/features/product_definitions/presentation/product_groups_def_screen.dart';
import 'package:vaps_erp/features/products/domain/entities/product_group.dart';
import 'package:vaps_erp/features/shared/check_circle_indocator.dart';
import 'package:vaps_erp/features/shared/controllers/enum_editing_controller.dart';
import 'package:vaps_erp/features/shared/sliver_bar_imply.dart';
import 'package:vaps_erp/features/taxes/domain/tax.dart';
import 'package:vaps_erp/features/taxes/presentation/providers/get_taxes_provider.dart';

@RoutePage()
class ProductParametersDefScreen extends StatefulWidget {
  const ProductParametersDefScreen({super.key, this.data});

  final ProductParametersData? data;

  @override
  State<ProductParametersDefScreen> createState() =>
      _ProductParametersDefScreenState();
}

class _ProductParametersDefScreenState
    extends State<ProductParametersDefScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  // json key: taxId
  final FieldOptionController _taxController = FieldOptionController();
  // json key: margin
  final TextEditingController _marginController = TextEditingController();
  // json key: minLevel
  final TextEditingController _minLevelController = TextEditingController();
  // json key: maxLevel
  final TextEditingController _maxLevelController = TextEditingController();
  // json key: canBelowZero
  bool _allowNegativeInventory = true;
  // json key: weightProduct
  bool _weightProduct = false;
  // json key: oddOnly
  bool _nonFractionalNum = false;
  // json key: serialNumberTracking
  bool _trackBySerialNum = false;
  // json key: useExpiredDate
  bool _useExpiredDate = false;
  // json key: trackingPartialNumber
  bool _trackByBatchNum = false;
  // json key: trackingByColor
  final ValueNotifier<bool> _trackByColor = ValueNotifier<bool>(false);
  // json key: trackingBySize
  final ValueNotifier<bool> _trackBySize = ValueNotifier<bool>(false);
  // json key: availableForOrder
  bool _availableForOrder = true;
  // json key: availableForSale
  bool _availableForSale = true;
  // json key: availableForPurchase
  bool _availableForPurcahse = true;
  // json key: availableForReturn
  bool _availableForReturn = true;
  // json key: isDisabled
  bool _isDisabled = false;

  @override
  void initState() {
    super.initState();
    if (widget.data != null) {
      final data = widget.data!;
      _taxController.state = data.tax;
      _marginController.text = '${data.margin!}';
      _minLevelController.text = '${data.minLevel!}';
      _maxLevelController.text = '${data.maxLevel!}';
      _allowNegativeInventory = data.canBelowZero!;
      _weightProduct = data.weightProduct!;
      _nonFractionalNum = data.oddOnly!;
      _trackBySerialNum = data.serialNumberTracking!;
      _useExpiredDate = data.useExpiredDate!;
      _trackByBatchNum = data.trackingPartialNumber ?? false;
      _trackByColor.value = data.trackingByColor!;
      _trackBySize.value = data.trackingBySize!;
      _availableForOrder = data.availableForOrder!;
      _availableForSale = data.availableForSale!;
      _availableForPurcahse = data.availableForPurchase!;
      _availableForReturn = data.availableForReturn!;
      _isDisabled = data.isDisabled!;
    }
  }

  @override
  void dispose() {
    super.dispose();
    _taxController.dispose();
    _marginController.dispose();
    _minLevelController.dispose();
    _maxLevelController.dispose();
    _trackByColor.dispose();
    _trackBySize.dispose();
  }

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
                  title: 'Parameters',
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
                            _buildTaxField(),
                            StringTextField(
                              TextEditingController(),
                              labelText: 'Select Tax Number',
                            ),
                            StringTextField(
                              _marginController,
                              labelText: 'Default 0%',
                            ),
                            StringTextField(
                              _minLevelController,
                              labelText: 'Default 0',
                            ),
                            StringTextField(
                              _maxLevelController,
                              labelText: 'Default 0',
                            ),
                            _buildDivider(),
                            SwitchField(
                              title: const Text('Allow negative inventory'),

                              value: _allowNegativeInventory,
                              onChanged: (value) {
                                _allowNegativeInventory = value;
                              },
                            ),
                            SwitchField(
                              title: const Text('Weight product'),
                              value: _weightProduct,
                              onChanged: (value) {
                                _weightProduct = value;
                              },
                            ),
                            SwitchField(
                              title: const Text('Non-fractional number'),
                              value: _nonFractionalNum,
                              onChanged: (value) {
                                _nonFractionalNum = value;
                              },
                            ),
                            _buildDivider(),
                            SwitchField(
                              title: const Text('Track by serial number'),
                              value: _trackBySerialNum,
                              onChanged: (value) {
                                _trackBySerialNum = value;
                              },
                            ),
                            SwitchField(
                              title: const Text('Use expiry date'),
                              value: _useExpiredDate,
                              onChanged: (value) {
                                _useExpiredDate = value;
                              },
                            ),
                            SwitchField(
                              title: const Text('Track by batch number'),
                              value: _trackByBatchNum,
                              onChanged: (value) {
                                _trackByBatchNum = value;
                              },
                            ),
                            SwitchField(
                              title: const Text('Track by color'),
                              value: _trackByColor.value,
                              onChanged: (value) {
                                _trackByColor.value = value;
                              },
                            ),
                            ValueListenableBuilder<bool>(
                              valueListenable: _trackByColor,
                              builder: (context, value, child) {
                                return AnimatedExpanded(
                                  expand: _trackByColor.value,
                                  child: _buildColorGroupsField(),
                                );
                              },
                            ),
                            SwitchField(
                              title: const Text('Track by size'),
                              value: _trackBySize.value,
                              onChanged: (value) {
                                _trackBySize.value = value;
                              },
                            ),
                            // ValueListenableBuilder<bool>(
                            //   valueListenable: _trackBySize,
                            //   builder: (context, value, child) {
                            //     return AnimatedExpanded(
                            //       expand: _trackBySize.value,
                            //       child: _buildSizeGroupsField(),
                            //     );
                            //   },
                            // ),
                            _buildDivider(),
                            SwitchField(
                              title: const Text('Available for order'),
                              value: _availableForOrder,
                              onChanged: (value) {
                                _availableForOrder = value;
                              },
                            ),
                            SwitchField(
                              title: const Text('Available for sale'),
                              value: _availableForSale,
                              onChanged: (value) {
                                _availableForSale = value;
                              },
                            ),
                            SwitchField(
                              title: const Text('Available for purchase'),
                              value: _availableForPurcahse,
                              onChanged: (value) {
                                _availableForPurcahse = value;
                              },
                            ),
                            SwitchField(
                              title: const Text('Available for return'),
                              value: _availableForReturn,
                              onChanged: (value) {
                                _availableForReturn = value;
                              },
                            ),
                            SwitchField(
                              title: const Text('Is disbaled'),
                              value: _isDisabled,
                              onChanged: (value) {
                                _isDisabled = value;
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
          text: const Text('Apply'),
          onPressed: () {
            if (_formKey.currentState?.validate() ?? false) {
              context.pop(
                ProductParametersData(
                  tax: _taxController.state!,
                  margin: double.tryParse(_marginController.text),
                  minLevel: double.tryParse(_minLevelController.text),
                  maxLevel: double.tryParse(_maxLevelController.text),
                  canBelowZero: _allowNegativeInventory,
                  weightProduct: _weightProduct,
                  oddOnly: _nonFractionalNum,
                  serialNumberTracking: _trackBySerialNum,
                  useExpiredDate: _useExpiredDate,
                  trackingByColor: _trackByColor.value,
                  trackingBySize: _trackBySize.value,
                  availableForOrder: _availableForOrder,
                  availableForSale: _availableForSale,
                  availableForPurchase: _availableForPurcahse,
                  availableForReturn: _availableForReturn,
                  isDisabled: _isDisabled,
                ),
              );
            }
          },
        ),
      ),
    );
  }

  Padding _buildDivider() {
    return const Padding(
      padding: EdgeInsets.symmetric(
        horizontal: 30.0,
      ),
      child: Divider(height: 32),
    );
  }

  ModalRadioPickerField<TaxBo> _buildTaxField() => ModalRadioPickerField(
    _taxController,
    labelText: 'Tax %',
    routeName: 'TaxesSheet',
    validator: ValueValidator.combine([
      RequiredValidator.localized(context),
    ]),
    itemCountListenable: (ref, query) {
      return ref
          .watch(
            getTaxesProvider((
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
        getTaxesProvider((
          page: page,
          query: query,
        )),
      );
    },
    itemBuilder: (context, ref, item) {
      return ListTile(
        title: Text(item.name),
        trailing: CheckCircleIndicator(
          isSelected: _taxController.text == item.name,
        ),
        onTap: () {
          context.pop(
            NameRef(
              id: item.id,
              name: '${item.name} — ${item.taxValue}%',
            ),
          );
        },
      );
    },
  );

  ModalRadioPickerField<NameRef> _buildColorGroupsField() =>
      ModalRadioPickerField(
        _taxController,
        labelText: 'Select Color Groups',
        routeName: 'ColorGroupsSheet',
        itemCountListenable: (ref, query) {
          return ref
              .watch(
                getColorGroupsProvider((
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
            getColorGroupsProvider((
              page: page,
              query: query,
            )),
          );
        },
        itemBuilder: (context, ref, item) {
          return ListTile(
            title: Text(item.name),
            trailing: CheckCircleIndicator(
              isSelected: _taxController.text == item.name,
            ),
            onTap: () {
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

  // ModalRadioPickerField<NameRef> _buildSizeGroupsField() =>
  //     ModalRadioPickerField(
  //       _taxController,
  //       labelText: 'Select Size Groups',
  //       routeName: 'SizeGroupsSheet',
  //       itemCountListenable: (ref, query) {
  //         return ref
  //             .watch(
  //               getSizeGroupsProvider((
  //                 page: 0,
  //                 query: query,
  //               )),
  //             )
  //             .whenData(
  //               (data) => data.pagination.totalElements,
  //             );
  //       },
  //       pageListenable: (ref, page, query) {
  //         return ref.watch(
  //           getSizeGroupsProvider((
  //             page: page,
  //             query: query,
  //           )),
  //         );
  //       },
  //       itemBuilder: (context, ref, item) {
  //         return ListTile(
  //           title: Text(item.name),
  //           trailing: CheckCircleIndicator(
  //             isSelected: _taxController.text == item.name,
  //           ),
  //           onTap: () {
  //             context.pop(
  //               NameRef(
  //                 id: item.id,
  //                 name: item.name,
  //               ),
  //             );
  //           },
  //         );
  //       },
  //     );
}
