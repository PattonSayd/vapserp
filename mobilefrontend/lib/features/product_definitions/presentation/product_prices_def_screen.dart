import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_library/ui_library.dart';
import 'package:vaps_erp/core/error_handling/try_format_action.dart';
import 'package:vaps_erp/core/extensions/iterable_extension.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/utils/validation/non_zero_validation.dart';
import 'package:vaps_erp/core/utils/validation/required_validator.dart';
import 'package:vaps_erp/core/utils/validation/value_validator.dart';
import 'package:vaps_erp/features/currencies/currency_provider.dart';
import 'package:vaps_erp/features/currencies/doimain/currency.dart';
import 'package:vaps_erp/features/prices/domain/price_type.dart';
import 'package:vaps_erp/features/prices/presentation/providers/prices_provider.dart';
import 'package:vaps_erp/features/product_definitions/domain/product_currency_data.dart';
import 'package:vaps_erp/features/product_definitions/presentation/product_definition_screen.dart';
import 'package:vaps_erp/features/product_definitions/presentation/product_groups_def_screen.dart';
import 'package:vaps_erp/features/shared/check_circle_indocator.dart';
import 'package:vaps_erp/features/shared/controllers/enum_editing_controller.dart';
import 'package:vaps_erp/features/shared/sliver_bar_imply.dart';
import 'package:vaps_erp/features/shared/popups/entry_popup.dart';
import 'package:vaps_erp/features/shared/show_pop_error.dart';
import 'package:vaps_erp/features/units/presentation/units_provider.dart';

import '../../units/domain/unit.dart';

@RoutePage()
class ProductPricesDefScreen extends StatefulWidget {
  const ProductPricesDefScreen({super.key, this.prices});

  final List<ProductPriceData>? prices;

  @override
  State<ProductPricesDefScreen> createState() => _ProductPricesDefScreenState();
}

class _ProductPricesDefScreenState extends State<ProductPricesDefScreen> {
  final List<ProductPriceData> _productPricesData = <ProductPriceData>[];

  @override
  void initState() {
    super.initState();
    if (widget.prices != null) {
      _productPricesData.addAll(widget.prices!);
    }
  }

  @override
  void dispose() {
    super.dispose();
  }

  static final String _routeName = 'PriceTypeDialogRoute';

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
                  title: 'Product Types',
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
                            ..._productPricesData.asMap().entries.map(
                              (entry) {
                                final index = entry.key;
                                final unit = entry.value;
                                return _buildPriceCard(index, unit);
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
        floatingActionButton: FloatingActionButton(
          onPressed: () async {
            final result = await openBlurredDialog<ProductPriceData?>(
              context,
              routeSettings: RouteSettings(name: _routeName),
              child: _DialogFormFields(priceList: _productPricesData),
            );

            // Add a small delay to ensure the dialog is fully dismissed before updating the state
            await Future.delayed(const Duration(milliseconds: 250));
            if (result != null) {
              setState(() {
                _productPricesData.add(result);
              });
            }
          },
          child: const Icon(Icons.add),
        ),
        bottomNavigationBar: BottomBarButton(
          text: const Text('Apply'),
          onPressed: () {
            context.pop(_productPricesData);
          },
        ),
      ),
    );
  }

  Widget _buildPriceCard(int index, ProductPriceData price) {
    return Card(
      elevation: 0,
      clipBehavior: Clip.antiAlias,
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        onTap: () async {
          final result = await openBlurredDialog<ProductPriceData?>(
            context,
            routeSettings: RouteSettings(name: _routeName),
            child: _DialogFormFields(
              current: price,
              priceList: _productPricesData,
              onDismiss: () {
                setState(() {
                  _productPricesData.removeAt(index);
                });
              },
            ),
          );
          // Add a small delay to ensure the dialog is fully dismissed before updating the state
          await Future.delayed(const Duration(milliseconds: 250));
          if (result != null) {
            setState(() {
              _productPricesData[index] = result;
            });
          }
        },
        title: Text(
          '${price.currency.displayName}${price.price}',
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 2.0),
          child: Text(
            [
              (price.currency.name),
              (price.unit.name),
              (price.priceType.name),
            ].joinSeparator(),
          ),
        ),
      ),
    );
  }
}

class _DialogFormFields extends StatefulWidget {
  const _DialogFormFields({
    this.current,
    required this.priceList,
    this.onDismiss,
  });

  final ProductPriceData? current;
  final List<ProductPriceData?> priceList;
  final void Function()? onDismiss;

  @override
  State<_DialogFormFields> createState() => __DialogFormFieldsState();
}

class __DialogFormFieldsState extends State<_DialogFormFields> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final FieldOptionController _priceTypeController = FieldOptionController();
  final FieldOptionController _unitController = FieldOptionController();
  final OptionController<Currency> _currencyController = OptionController();
  final TextEditingController _priceController = TextEditingController();

  late final isCreate = widget.current == null;

  @override
  void initState() {
    if (!isCreate) {
      _priceTypeController.state = widget.current!.priceType;
      _unitController.state = widget.current!.unit;
      _currencyController.state = widget.current!.currency;
      _priceController.text = widget.current!.price.toString();
    }
    super.initState();
  }

  @override
  void dispose() {
    _priceTypeController.dispose();
    _unitController.dispose();
    _currencyController.dispose();
    _priceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return EntryDialog(
      dialogType: isCreate ? EntryDialogType.create : EntryDialogType.edit,
      title: isCreate ? "New Price" : "Edit Price",
      onConfirm: () {
        if (_formKey.currentState?.validate() ?? false) {
          tryFormatException(
            context,
            () {
              final newPrice = ProductPriceData.fromEntity(
                priceType: _priceTypeController.state!,
                unit: _unitController.state!,
                currency: _currencyController.state!,
                price: _priceController.text,
              );

              if (widget.current == newPrice) {
                return context.pop(newPrice);
              }

              final exists = widget.priceList.any((e) => e == newPrice);

              if (exists) {
                showPopError(
                  context,
                  title: const Text('Error adding price'),
                  message: 'This price already exists',
                );
              } else {
                context.pop(newPrice);
              }
            },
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
            _buildPriceTypeField(),
            _buildUnitField(),
            _buildCurrencyField(),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
              child: LabeledField(
                label: 'Price',
                child: AutoTextField(
                  controller: _priceController,
                  useClearAction: true,
                  decoration: const InputDecoration(
                    hintText: 'Default is 0',
                  ),
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  inputFormatters: [
                    decimalFormatter4Digits,
                  ],
                  validator: ValueValidator.combine([
                    RequiredValidator.localized(context),
                    NonZeroValidator.localized(context),
                  ]),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  ModalRadioPickerField<PriceType> _buildPriceTypeField() =>
      ModalRadioPickerField(
        _priceTypeController,
        labelText: 'Price Type',
        routeName: 'PriceSheetRoute',
        validator: ValueValidator.combine([
          RequiredValidator.localized(context),
        ]),
        itemCountListenable: (ref, query) {
          return ref
              .watch(
                getPriceTypesProvider((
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
            getPriceTypesProvider((
              page: page,
              query: query,
            )),
          );
        },
        itemBuilder: (context, ref, item) {
          return ListTile(
            title: Text(item.name),
            trailing: CheckCircleIndicator(
              isSelected: _priceTypeController.text == item.name,
            ),
            onTap: () {
              context.pop(item);
            },
          );
        },
      );

  ModalRadioPickerField<Unit> _buildUnitField() => ModalRadioPickerField(
    _unitController,
    labelText: 'Unit',
    routeName: 'UnitSheetRoute',
    validator: ValueValidator.combine([
      RequiredValidator.localized(context),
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

  ModalRadioPickerField<Currency> _buildCurrencyField() =>
      ModalRadioPickerField(
        _currencyController,
        labelText: 'Currency',
        routeName: 'CurrencySheetRoute',
        validator: ValueValidator.combine([
          RequiredValidator.localized(context),
        ]),
        itemCountListenable: (ref, query) {
          return ref
              .watch(
                getCurrenciesProvider((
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
            getCurrenciesProvider((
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
              context.pop(item);
            },
          );
        },
      );
}
