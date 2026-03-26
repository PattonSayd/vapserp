import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_library/ui_library.dart';
import 'package:vaps_erp/app/router/app_router.gr.dart';
import 'package:vaps_erp/core/extensions/date_time_extension.dart';
import 'package:vaps_erp/core/extensions/string_extension.dart';
import 'package:vaps_erp/core/extensions/widget_ref_extension.dart';
import 'package:vaps_erp/features/currencies/currency_provider.dart';
import 'package:vaps_erp/features/documents/components/save_and_print_buttons.dart';
import 'package:vaps_erp/features/documents/customer/customer_picker_field.dart';
import 'package:vaps_erp/features/documents/models/form_state_base.dart';
import 'package:vaps_erp/features/documents/models/document_indexed_page.dart';
import 'package:vaps_erp/features/documents/components/document_basket_page_child.dart';
import 'package:vaps_erp/features/documents/components/document_summary_page_child.dart';
import 'package:vaps_erp/features/documents/projects/project_picker_field.dart';
import 'package:vaps_erp/features/documents/responsibility_center/repsonsibility_center_picker_filed.dart';
import 'package:vaps_erp/features/sale_management/documents/sale_waybill/presentation/provider/sale_waybill_form_controller.dart';
import 'package:vaps_erp/features/sale_management/documents/sale_waybill/presentation/provider/sale_waybill_header_controller.dart';
import 'package:vaps_erp/features/documents/components/document_page_views.dart';
import 'package:vaps_erp/features/sale_management/documents/sale_waybill/presentation/provider/sale_waybill_provider.dart';
import 'package:vaps_erp/features/documents/store_branch/store_branch_picker_field.dart';
import 'package:vaps_erp/features/shared/appbar/modal_appbar.dart';

import 'package:vaps_erp/features/shared/check_circle_indocator.dart';
import 'package:vaps_erp/features/warehouses/presentation/warehouse_picker_field.dart';

@RoutePage()
class SaleWaybillMainScreen extends ConsumerStatefulWidget {
  const SaleWaybillMainScreen({super.key});

  @override
  ConsumerState<SaleWaybillMainScreen> createState() =>
      _SaleWaybillMainScreenState();
}

class _SaleWaybillMainScreenState extends ConsumerState<SaleWaybillMainScreen> {
  final _formKey = GlobalKey<FormState>();
  final _docSerialController = TextEditingController();
  final _externalDocNoController = TextEditingController();

  SaleWaybillHeaderState get _state =>
      ref.read(saleWaybillHeaderControllerProvider);

  SaleWaybillHeaderController get _controller =>
      ref.read(saleWaybillHeaderControllerProvider.notifier);

  @override
  void dispose() {
    _docSerialController.dispose();
    _externalDocNoController.dispose();
    super.dispose();
  }

  void _onAddItem() async {
    final newForms = await context.pushRoute<List<ProductFormStateBase>>(
      const SaleWaybillCatalogRoute(),
    );

    if (newForms != null) {
      _controller.mergeForms(newForms.whereType<SaleWaybillFormState>());
    }
  }

  void _onTapItem(SaleWaybillFormState data, int index) async {
    final form = await context.pushRoute<SaleWaybillFormState>(
      SaleWaybillFormRoute(
        state: data,
        qtyReadOnly: data.product.hasTracking,
      ),
    );

    if (form != null) {
      final forms = [..._state.forms];
      forms[index] = form;
      _controller.setForms(forms);
    }
  }

  @override
  Widget build(BuildContext context) {
    // for keeping the state
    ref.listen(saleWaybillHeaderControllerProvider, (_, __) {});
    ref.listen(currentCurrencyProvider, (_, __) {});

    ref.easyListen(
      saleWaybillMutationProvider,
      whenData: (_) {
        context.pop();
      },
    );

    ref.listen(
      saleWaybillHeaderControllerProvider.select(
        (state) => state.customer,
      ),
      (_, state) {
        ref.read(currentCurrencyProvider.notifier).update(state!.currency);
      },
    );

    return DocumentPageViews(
      nextPageButton: _renderSingleButton(),
      saveButton: SaveAndPrintButtons(
        onPrint: () {},
        onSave: () {
          final request = _state.createRequest();
          ref.read(saleWaybillMutationProvider.notifier).create(request);
        },
      ),
      children: DocumentIndexedPage.values
          .map(
            (page) => switch (page) {
              DocumentIndexedPage.header => _renderHeaderView(),
              DocumentIndexedPage.basket => Consumer(
                builder: (_, WidgetRef ref, __) {
                  final forms = ref.watch(
                    saleWaybillHeaderControllerProvider.select(
                      (state) => state.forms,
                    ),
                  );
                  return DocumentBasketView<SaleWaybillFormState>(
                    forms: forms,
                    onAdd: _onAddItem,
                    onTap: _onTapItem,
                    onRemove: (index) {
                      _controller.removeAt(index);
                    },
                  );
                },
              ),
              DocumentIndexedPage.summary => DocumentSummaryView(
                forms: _state.forms,
              ),
            },
          )
          .toList(),
    );
  }

  Widget _renderSingleButton() {
    return Consumer(
      builder: (context, ref, child) {
        final value = ref.watch(
          saleWaybillHeaderControllerProvider.select(
            (state) => state.forms,
          ),
        );

        final view = DocumentPageViews.of(context);
        final selectedIndex = view.selectedIndex;
        final isEmpty =
            value.isEmpty == true &&
            selectedIndex == DocumentIndexedPage.basket.index;

        return FilledButton(
          onPressed: isEmpty
              ? null
              : () {
                  if (selectedIndex == DocumentIndexedPage.header.index) {
                    if (_formKey.currentState?.validate() ?? false) {
                      view.goNextPage();
                    }
                  } else if (selectedIndex ==
                      DocumentIndexedPage.basket.index) {
                    view.goNextPage();
                  }
                },
          child: const Icon(
            Icons.arrow_right_alt_outlined,
            size: 36,
          ),
        );
      },
    );
  }

  Widget _renderHeaderView() {
    return Form(
      key: _formKey,
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 9, horizontal: 12),
        child: SurfaceContainer(
          child: Consumer(
            builder: (context, ref, child) {
              return Column(
                children: [
                  StockTansferTypePickerField(
                    initialValue: _state.transactionType,
                    onChanged: _controller.setTransactionType,
                  ),
                  AutoTextField(
                    initialValue: _state.docSerial,
                    onChanged: _controller.setDocSerial,
                    useClearAction: true,
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z0-9]')),
                      LengthLimitingTextInputFormatter(4),
                    ],
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'This field is required';
                      }
                      if (value.length != 4) {
                        return 'Doc. Serial must be 4 characters long';
                      }
                      return null;
                    },
                    decoration: const InputDecoration(
                      labelText: 'Doc. Serial',
                    ),
                  ),
                  AutoTextField(
                    initialValue: _state.externalDocNo,
                    onChanged: _controller.setExternalDocNo,
                    useClearAction: true,
                    decoration: const InputDecoration(
                      labelText: 'External Document No',
                    ),
                  ),

                  ValueFormField<DateTime>(
                    initialValue: _state.docDateTime,
                    onChanged: _controller.setDocDateTime,
                    validator: (value) {
                      if (value == null) {
                        return 'This field is required';
                      }
                      return null;
                    },
                    displayValue: (value) => value.toUiDate(),
                    onTap: (context, value) async {
                      final pickedDate = await openDatePicker(
                        context: context,
                        locale: Localizations.localeOf(context),
                        useRootNavigator: false,
                        initialDate: value ?? DateTime.now(),
                        firstDate: DateTime(2000),
                        lastDate: DateTime(2100),
                      );

                      await Future.delayed(const Duration(milliseconds: 300));
                      return pickedDate;
                    },

                    decoration: const InputDecoration(
                      labelText: 'Doc. Date',
                      suffixIcon: Icon(CupertinoIcons.calendar),
                    ),
                  ),
                  ValueFormField<DateTime>(
                    useClearAction: true,
                    initialValue: _state.externalDocDateTime,
                    onChanged: _controller.setExternalDocDateTime,
                    displayValue: (value) => value.toUiDate(),
                    onTap: (context, value) async {
                      final pickedDate = await openDatePicker(
                        context: context,
                        locale: Localizations.localeOf(context),
                        useRootNavigator: false,
                        initialDate: value ?? DateTime.now(),
                        firstDate: DateTime(2000),
                        lastDate: DateTime(2100),
                      );

                      await Future.delayed(const Duration(milliseconds: 300));
                      return pickedDate;
                    },
                    decoration: const InputDecoration(
                      enabled: true,
                      labelText: 'External Doc. date',
                      suffixIcon: Icon(CupertinoIcons.calendar),
                    ),
                  ),
                  Consumer(
                    builder: (context, ref, child) {
                      final hasLine = ref.watch(
                        saleWaybillHeaderControllerProvider.select(
                          (state) => state.forms.isNotEmpty,
                        ),
                      );

                      return CustomerPickerField(
                        enabled: !hasLine,
                        initialValue: _state.customer,
                        onChanged: _controller.setCustomer,
                      );
                    },
                  ),
                  Consumer(
                    builder: (_, WidgetRef ref, __) {
                      ref.watch(
                        saleWaybillHeaderControllerProvider.select(
                          (state) => state.customer,
                        ),
                      );

                      final enabled = _state.hasChainOfStores;
                      return AnimatedExpanded(
                        expand: enabled,
                        child: StoreBranchPickerField(
                          key: ValueKey(_state.customer?.id),
                          initialValue: _state.branch,
                          customerId: _state.customer?.id,
                          onChanged: _controller.setBranch,
                          validator: (value) {
                            if (enabled && value == null) {
                              return 'This field is required';
                            }
                            return null;
                          },
                        ),
                      );
                    },
                  ),
                  Consumer(
                    builder: (context, ref, child) {
                      final hasLine = ref.watch(
                        saleWaybillHeaderControllerProvider.select(
                          (state) => state.forms.isNotEmpty,
                        ),
                      );

                      return WarehousePickerField(
                        enabled: !hasLine,
                        initialValue: _state.warehouse,
                        onChanged: _controller.setWarehouse,
                      );
                    },
                  ),
                  ProjectPickerField(
                    initialValue: _state.project,
                    onChanged: _controller.setProject,
                  ),
                  ResponsibilityCenterPickerField(
                    initialValue: _state.respCenter,
                    onChanged: _controller.setRespCenter,
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

enum StockTransferType {
  wholesale('WHOLESALE'),
  retail('RETAIL'),
  foreignTrade('FOREIGN_TRADE'),
  stockTransfer('STOCK_TRANSFER'),
  wastage('WASTAGE'),
  consumption('CONSUMPTION'),
  transfer('TRANSFER'),
  production('PRODUCTION'),
  inventoryCount('INVENTORY_COUNT'),
  stockOpeningBalance('STOCK_OPENING_BALANCE'),
  importExport('IMPORT_EXPORT');

  final String value;

  const StockTransferType(this.value);

  static StockTransferType fromValue(String value) {
    return StockTransferType.values.firstWhere(
      (e) => e.value == value,
      orElse: () => StockTransferType.wholesale,
    );
  }

  // Localize the enum value
  String localize(BuildContext context) {
    return switch (this) {
      StockTransferType.wholesale => 'Wholesale',
      StockTransferType.retail => 'Retail',
      StockTransferType.foreignTrade => 'Foreign Trade',
      StockTransferType.stockTransfer => 'Stock Transfer',
      StockTransferType.wastage => 'Wastage',
      StockTransferType.consumption => 'Consumption',
      StockTransferType.transfer => 'Transfer',
      StockTransferType.production => 'Production',
      StockTransferType.inventoryCount => 'Inventory Count',
      StockTransferType.stockOpeningBalance => 'Stock Opening Balance',
      StockTransferType.importExport => 'Import/Export',
    };
  }
}

class ValueFormField<T> extends FormField<T> {
  ValueFormField({
    super.key,
    super.initialValue,
    required FutureOr<T?> Function(BuildContext context, T? value) onTap,
    required String Function(T value) displayValue,
    InputDecoration decoration = const InputDecoration(),
    super.validator,
    bool useClearAction = false,
    ValueChanged<T?>? onChanged,
    super.onReset,
    super.enabled,
    AutovalidateMode super.autovalidateMode =
        AutovalidateMode.onUserInteraction,
  }) : super(
         builder: (state) {
           final value = state.value;
           final theme = Theme.of(state.context);

           final textStyle = theme.textTheme.bodyLarge!.copyWith(
             color: enabled
                 ? theme.colorScheme.onSurface
                 : theme.colorScheme.onSurface.withValues(
                     alpha: .38,
                   ), // замутнение
           );

           final suffixIcon = value != null && enabled && useClearAction
               ? GestureDetector(
                   onTap: () {
                     state.didChange(null);
                     onChanged?.call(null);
                   },
                   child: Icon(
                     CupertinoIcons.clear_thick_circled,
                     size: 18,
                     color: theme.colorScheme.onSurface.withValues(
                       alpha: .4,
                     ),
                   ),
                 )
               : decoration.suffixIcon;

           final effectiveDecoration = decoration.copyWith(
             enabled: enabled,
             errorText: state.errorText,
             suffixIcon: enabled ? suffixIcon : const SizedBox.shrink(),
           );

           return GestureDetector(
             onTap: !enabled
                 ? null
                 : () async {
                     final picked = await onTap(state.context, value);
                     if (picked != null) {
                       state.didChange(picked);
                       onChanged?.call(picked);
                     }
                   },
             child: InputDecorator(
               isEmpty: value == null,
               isFocused: false,
               decoration: effectiveDecoration,
               child: Text(
                 value == null ? '' : displayValue(value),
                 style: textStyle,
               ),
             ),
           );
         },
       );
}

class SurfaceContainer extends StatelessWidget {
  const SurfaceContainer({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(12),
  });

  final Widget child;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Material(
      clipBehavior: Clip.hardEdge,
      borderRadius: BorderRadius.circular(16),
      color: theme.colorScheme.surfaceBright,
      child: Padding(
        padding: padding,
        child: child,
      ),
    );
  }
}

class StockTansferTypePickerField extends ConsumerWidget {
  const StockTansferTypePickerField({
    super.key,
    required this.initialValue,
    required this.onChanged,
  });

  final StockTransferType? initialValue;
  final ValueChanged<StockTransferType?> onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ValueFormField<StockTransferType>(
      initialValue: initialValue,
      displayValue: (value) => value.localize(context).capitalize(),
      onChanged: onChanged,
      onTap: (context, value) {
        return openBottomSelection<StockTransferType>(
          context: context,
          isScrollControlled: true,
          routeName: 'StockTransferTypePickerFieldRoute',
          builder: (context) => SheetDataContainer(
            title: 'Transaction type',
            itemCount: 2,
            itemBuilder: (context, index) {
              final item = StockTransferType.values[index];
              final name = item.localize(context).capitalize();
              return ListTile(
                title: Text(name),
                trailing: CheckCircleIndicator(
                  isSelected: value?.value == item.value,
                ),
                onTap: () => context.pop(item),
              );
            },
          ),
        );
      },
      decoration: const InputDecoration(
        labelText: 'Transaction type',
        suffixIcon: Icon(Icons.arrow_drop_down),
      ),
    );
  }
}

class SheetDataContainer extends StatelessWidget {
  const SheetDataContainer({
    super.key,
    required this.itemBuilder,
    required this.itemCount,
    required this.title,
  });

  final NullableIndexedWidgetBuilder itemBuilder;
  final int itemCount;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ModalAppBar(
          title: title,
          onClose: () => context.pop(),
        ),
        SafeArea(
          child: Padding(
            padding: const EdgeInsetsGeometry.symmetric(
              horizontal: 12,
            ),
            child: SurfaceContainer(
              padding: EdgeInsets.zero,
              child: ListView.separated(
                itemCount: itemCount,
                shrinkWrap: true,
                separatorBuilder: (_, __) => const Divider(
                  height: 0,
                  endIndent: 12,
                  indent: 12,
                ),
                itemBuilder: itemBuilder,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
