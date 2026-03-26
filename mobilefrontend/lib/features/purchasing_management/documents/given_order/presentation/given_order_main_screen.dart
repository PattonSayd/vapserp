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
import 'package:vaps_erp/core/mixins/discount_mixin.dart';
import 'package:vaps_erp/features/currencies/currency_provider.dart';
import 'package:vaps_erp/features/documents/address/address_picker_field.dart';
import 'package:vaps_erp/features/documents/components/save_and_print_buttons.dart';
import 'package:vaps_erp/features/documents/customer/customer_picker_field.dart';
import 'package:vaps_erp/features/documents/import_document/import_document_picker_field.dart';
import 'package:vaps_erp/features/documents/models/document_item_type.dart';
import 'package:vaps_erp/features/documents/models/form_state_base.dart';
import 'package:vaps_erp/features/documents/models/document_indexed_page.dart';
import 'package:vaps_erp/features/documents/components/document_summary_page_child.dart';
import 'package:vaps_erp/features/documents/projects/project_picker_field.dart';
import 'package:vaps_erp/features/documents/responsibility_center/repsonsibility_center_picker_filed.dart';
import 'package:vaps_erp/features/documents/components/document_page_views.dart';
import 'package:vaps_erp/features/documents/store_branch/store_branch_picker_field.dart';
import 'package:vaps_erp/features/purchasing_management/documents/given_order/presentation/provider/given_order_form_controller.dart';
import 'package:vaps_erp/features/purchasing_management/documents/given_order/presentation/provider/given_order_header_controller.dart';
import 'package:vaps_erp/features/purchasing_management/documents/given_order/presentation/provider/given_order_provider.dart';
import 'package:vaps_erp/features/sale_management/documents/received_order/presentation/provider/expense_form_controller.dart';
import 'package:vaps_erp/features/sale_management/documents/received_order/presentation/provider/fixed_asset_form_controller.dart';
import 'package:vaps_erp/features/sale_management/documents/received_order/presentation/provider/service_form_controller.dart';
import 'package:vaps_erp/features/sale_management/documents/sale_waybill/presentation/sale_waybill_form_screen.dart';
import 'package:vaps_erp/features/sale_management/documents/sale_waybill/presentation/sale_waybill_main_screen.dart';

import 'package:vaps_erp/features/warehouses/presentation/warehouse_picker_field.dart';

@RoutePage()
class GivenOrderMainScreen extends ConsumerStatefulWidget {
  const GivenOrderMainScreen({super.key});

  @override
  ConsumerState<GivenOrderMainScreen> createState() =>
      _GivenOrderMainScreenState();
}

class _GivenOrderMainScreenState extends ConsumerState<GivenOrderMainScreen> {
  final _formKey = GlobalKey<FormState>();
  final _docSerialController = TextEditingController();
  final _externalDocNoController = TextEditingController();

  GivenOrderHeaderState get _state =>
      ref.read(givenOrderHeaderControllerProvider);

  GivenOrderHeaderController get _controller =>
      ref.read(givenOrderHeaderControllerProvider.notifier);

  @override
  void dispose() {
    _docSerialController.dispose();
    _externalDocNoController.dispose();
    super.dispose();
  }

  PageRouteInfo _getRouteForItem(DocumentItemType item) {
    return switch (item) {
      DocumentItemType.stock => const GivenOrderCatalogRoute(),
      DocumentItemType.service => ServiceFormRoute(
        state: ServiceFormState(
          customer: _state.customer!,
          warehouse: _state.warehouse!,
          respCenter: _state.respCenter,
          project: _state.project,
        ),
      ),
      DocumentItemType.expense => ExpenseFormRoute(
        state: ExpenseFormState(
          customer: _state.customer!,
          warehouse: _state.warehouse!,
          respCenter: _state.respCenter,
          project: _state.project,
        ),
      ),
      DocumentItemType.fixedAsset => FixedAssetFormRoute(
        state: FixedAssetFormState(
          customer: _state.customer!,
          warehouse: _state.warehouse!,
          respCenter: _state.respCenter,
          project: _state.project,
        ),
      ),
    };
  }

  void _mergeResult(Object result) {
    switch (result) {
      case List<ProductFormStateBase> forms:
        _controller.mergeStockForms(forms);
      case ServiceFormState form:
        _controller.mergeServiceForm(form);
      case ExpenseFormState form:
        _controller.mergeExpenseForm(form);
      case FixedAssetFormState form:
        _controller.mergeFixedAssetForm(form);
    }
  }

  void _onAddItem() async {
    openBottomSelection<DocumentItemType>(
      context: context,
      isScrollControlled: true,
      routeName: 'StockTransferTypePickerFieldRoute',
      builder: (context) => SheetDataContainer(
        title: 'Select item type',
        itemCount: DocumentItemType.values.length,
        itemBuilder: (context, index) {
          final item = DocumentItemType.values[index];
          final name = item.localize(context).capitalize();
          return ListTile(
            title: Text(name),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () async {
              final route = _getRouteForItem(item);
              final result = await context.pushRoute(route);
              if (result != null && context.mounted) {
                context.pop();
                _mergeResult(result);
              }
            },
          );
        },
      ),
    );
  }

  void _onTapItem(FormStateBase data, int index) async {
    final result = await switch (data) {
      GivenOrderFormState form => context.pushRoute<GivenOrderFormState>(
        GivenOrderFormRoute(
          state: form,
          qtyReadOnly: form.product.hasTracking,
        ),
      ),
      ServiceFormState form => context.pushRoute<ServiceFormState>(
        ServiceFormRoute(
          state: form,
        ),
      ),
      ExpenseFormState form => context.pushRoute<ExpenseFormState>(
        ExpenseFormRoute(
          state: form,
        ),
      ),
      FixedAssetFormState form => context.pushRoute<FixedAssetFormState>(
        FixedAssetFormRoute(
          state: form,
        ),
      ),
      _ => null,
    };

    if (result != null) {
      final forms = [..._state.forms];
      forms[index] = result;
      _controller.setForms(forms);
    }
  }

  @override
  Widget build(BuildContext context) {
    // for keeping the state
    ref.listen(givenOrderHeaderControllerProvider, (_, __) {});
    ref.listen(currentCurrencyProvider, (_, __) {});

    ref.easyListen(
      givenOrderMutationProvider,
      whenData: (_) {
        context.pop();
      },
    );

    ref.listen(
      givenOrderHeaderControllerProvider.select(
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
          ref.read(givenOrderMutationProvider.notifier).create(request);
        },
      ),
      children: DocumentIndexedPage.values
          .map(
            (page) => switch (page) {
              DocumentIndexedPage.header => _renderHeaderView(),
              DocumentIndexedPage.basket => Consumer(
                builder: (_, WidgetRef ref, __) {
                  final forms = ref.watch(
                    givenOrderHeaderControllerProvider.select(
                      (state) => state.forms,
                    ),
                  );
                  return _DocumentBasketView(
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
          givenOrderHeaderControllerProvider.select(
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
                        givenOrderHeaderControllerProvider.select(
                          (state) => state.forms.isNotEmpty,
                        ),
                      );

                      return CustomerPickerField(
                        enabled: !hasLine,
                        labelText: 'Supplier',
                        initialValue: _state.customer,
                        onChanged: _controller.setCustomer,
                      );
                    },
                  ),
                  Consumer(
                    builder: (_, WidgetRef ref, __) {
                      ref.watch(
                        givenOrderHeaderControllerProvider.select(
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
                    builder: (_, WidgetRef ref, __) {
                      final customer = ref.watch(
                        givenOrderHeaderControllerProvider.select(
                          (state) => state.customer,
                        ),
                      );

                      final enabled = customer != null;
                      return AnimatedExpanded(
                        expand: enabled,
                        child: ImportDocumentPickerField(
                          key: ValueKey(_state.customer?.id),
                          initialValue: _state.importDocument,
                          customerId: _state.customer?.id,
                          onChanged: _controller.setImportDocument,
                          enabled: enabled,
                        ),
                      );
                    },
                  ),
                  Consumer(
                    builder: (_, WidgetRef ref, __) {
                      final customer = ref.watch(
                        givenOrderHeaderControllerProvider.select(
                          (state) => state.customer,
                        ),
                      );

                      final enabled = customer != null;
                      return AnimatedExpanded(
                        expand: enabled,
                        child: AddressPickerField(
                          key: ValueKey(_state.customer?.id),
                          initialValue: _state.address,
                          customerId: _state.customer?.id,
                          onChanged: _controller.setAddress,
                          enabled: enabled,
                        ),
                      );
                    },
                  ),
                  Consumer(
                    builder: (context, ref, child) {
                      final hasLine = ref.watch(
                        givenOrderHeaderControllerProvider.select(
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

class _DocumentBasketView extends ConsumerWidget {
  const _DocumentBasketView({
    required this.forms,
    required this.onAdd,
    required this.onTap,
    this.onRemove,
  });

  final List<FormStateBase> forms;
  final VoidCallback onAdd;
  final void Function(FormStateBase data, int index) onTap;
  final void Function(int index)? onRemove;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme scheme = theme.colorScheme;
    final bgColor = scheme.surfaceBright;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          const SizedBox(height: 16),
          DecoratedBox(
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(12),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Basket',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  IconButton.filled(
                    onPressed: onAdd,
                    icon: const Icon(Icons.add, size: 16, weight: 700),
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      textStyle: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                      backgroundColor: scheme.primary,
                      foregroundColor: scheme.onPrimary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 1),
          Expanded(
            child: ListView.separated(
              separatorBuilder: (context, index) => const SizedBox(height: 4),
              itemCount: forms.length + 1,
              itemBuilder: (context, index) {
                if (index == forms.length) {
                  final subtotal = forms.fold<num>(
                    0,
                    (sum, item) => sum + item.subTotal,
                  );

                  return Container(
                    decoration: BoxDecoration(
                      color: scheme.inverseSurface,
                      borderRadius: const BorderRadius.vertical(
                        bottom: Radius.circular(12),
                      ),
                    ),
                    padding: const EdgeInsets.symmetric(
                      vertical: 10,
                      horizontal: 12,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Subtotal',
                          style: TextStyle(
                            color: scheme.onInverseSurface,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        CurrencySymbolText(
                          subtotal,
                          builder: (context, text, currency) => Text(
                            '$text ${currency.symbol}',
                            style: TextStyle(
                              color: scheme.onInverseSurface,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }

                final state = forms[index];

                return Dismissible(
                  background: Container(
                    color: theme.colorScheme.errorContainer,
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20),
                    child: const Icon(Icons.delete),
                  ),
                  direction: DismissDirection.endToStart,
                  // key: ValueKey(state.product.id),
                  key: UniqueKey(),
                  onDismissed: (direction) {
                    final title = switch (state) {
                      ProductFormStateBase s => s.product.name,
                      ServiceFormState s => s.serviceItem!.name,
                      ExpenseFormState s => s.expense!.name,
                      FixedAssetFormState s => s.fixedAsset!.name,
                      _ => 'Item',
                    };

                    if (onRemove != null) {
                      onRemove!.call(index);
                      HapticFeedback.mediumImpact();
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          duration: const Duration(milliseconds: 800),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 4,
                          ),
                          content: Row(
                            children: [
                              const Icon(
                                Icons.check_circle,
                                size: 18,
                                color: Colors.green,
                              ),
                              const SizedBox(width: 12),
                              Text('$title removed'),
                            ],
                          ),
                        ),
                      );
                    }
                  },
                  child: GestureDetector(
                    onTap: () => onTap.call(state, index),
                    child: _CheckCard<FormStateBase>(state: state),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _CheckCard<T extends FormStateBase> extends StatelessWidget {
  const _CheckCard({required this.state});

  final T state;

  ({String code, String name, DocumentItemType type, num taxAmount})
  get displayInfo {
    return switch (state) {
      GivenOrderFormState s => (
        code: s.product.code,
        name: s.product.name,
        type: s.itemType,
        taxAmount: s.totalTaxAmount,
      ),
      ServiceFormState s => (
        code: s.serviceItem!.taxCode,
        name: s.serviceItem!.name,
        type: s.itemType,

        taxAmount: s.totalTaxAmount,
      ),
      ExpenseFormState s => (
        code: s.expense!.code,
        name: s.expense!.name,
        type: s.itemType,

        taxAmount: s.totalTaxAmount,
      ),
      FixedAssetFormState s => (
        code: s.fixedAsset!.code,
        name: s.fixedAsset!.name,
        type: s.itemType,
        taxAmount: s.totalTaxAmount,
      ),
      _ => (
        code: 'Item',
        name: 'Item',
        type: DocumentItemType.stock,
        taxAmount: 0,
      ),
    };
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final t = theme.textTheme;
    final textColor = theme.colorScheme.onSurface.withValues(alpha: 100);

    final discountAmount = (state as DiscountMixin).discountAmount;

    Widget priceLine(String key, num value) => Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(key, style: t.labelMedium?.copyWith(color: textColor)),
        const SizedBox(width: 6),
        CurrencySymbolText(
          value,
          builder: (context, text, currency) => Text(
            '$text ${currency.symbol}',
            style: t.labelMedium?.copyWith(
              color: textColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );

    return ColoredBox(
      color: theme.colorScheme.surfaceBright,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        displayInfo.code,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: t.titleSmall?.copyWith(),
                      ),
                      Flexible(
                        child: Text(
                          displayInfo.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: t.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      const SizedBox(height: 4),
                      DefaultTextStyle(
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: t.bodySmall!.copyWith(color: textColor),
                        child: Row(
                          children: [
                            DecimalText(
                              state.qtyCount,
                              builder: (context, text) => Text(text),
                            ),
                            const SizedBox(width: 4),
                            const Text('×'),
                            const SizedBox(width: 4),
                            CurrencySymbolText(
                              state.selectedPrice,
                              builder: (context, text, currency) => Text(
                                '$text ${currency.symbol}',
                                style: t.bodySmall?.copyWith(color: textColor),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Type: ${displayInfo.type.localize(context)}',
                      style: t.labelMedium?.copyWith(
                        color: textColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    priceLine('Discount:', discountAmount),
                    const SizedBox(height: 4),
                    priceLine('Tax:', displayInfo.taxAmount),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 8),
            const Divider(height: 1),
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Row(
                children: [
                  Text(
                    'NetAmount:',
                    style: t.labelLarge?.copyWith(color: textColor),
                  ),
                  const Spacer(),
                  CurrencySymbolText(
                    state.netAmount,
                    builder: (context, text, currency) => Text(
                      '$text ${currency.symbol}',
                      style: t.titleSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
