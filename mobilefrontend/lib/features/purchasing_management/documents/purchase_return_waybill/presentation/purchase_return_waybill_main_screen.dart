import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_library/ui_library.dart';
import 'package:vaps_erp/app/router/app_router.gr.dart';
import 'package:vaps_erp/core/extensions/date_time_extension.dart';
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
import 'package:vaps_erp/features/purchasing_management/documents/purchase_return_waybill/presentation/provider/purchase_return_waybill_form_controller.dart';
import 'package:vaps_erp/features/purchasing_management/documents/purchase_return_waybill/presentation/provider/purchase_return_waybill_header_controller.dart';
import 'package:vaps_erp/features/purchasing_management/documents/purchase_return_waybill/presentation/provider/purchase_return_waybill_provider.dart';
import 'package:vaps_erp/features/documents/components/document_page_views.dart';
import 'package:vaps_erp/features/documents/store_branch/store_branch_picker_field.dart';
import 'package:vaps_erp/features/sale_management/documents/sale_waybill/presentation/sale_waybill_main_screen.dart';

import 'package:vaps_erp/features/warehouses/presentation/warehouse_picker_field.dart';

@RoutePage()
class PurchaseReturnWaybillMainScreen extends ConsumerStatefulWidget {
  const PurchaseReturnWaybillMainScreen({super.key});

  @override
  ConsumerState<PurchaseReturnWaybillMainScreen> createState() =>
      _PurchaseReturnWaybillMainScreenState();
}

class _PurchaseReturnWaybillMainScreenState
    extends ConsumerState<PurchaseReturnWaybillMainScreen> {
  final _formKey = GlobalKey<FormState>();
  final _docSerialController = TextEditingController();
  final _externalDocNoController = TextEditingController();

  PurchaseReturnWaybillHeaderState get _state =>
      ref.read(purchaseReturnWaybillHeaderControllerProvider);

  PurchaseReturnWaybillHeaderController get _controller =>
      ref.read(purchaseReturnWaybillHeaderControllerProvider.notifier);

  @override
  void dispose() {
    _docSerialController.dispose();
    _externalDocNoController.dispose();
    super.dispose();
  }

  void _onAddItem() async {
    final newForms = await context.pushRoute<List<ProductFormStateBase>>(
      const PurchaseReturnWaybillCatalogRoute(),
    );

    if (newForms != null) {
      _controller.mergeForms(
        newForms.whereType<PurchaseReturnWaybillFormState>(),
      );
    }
  }

  void _onTapItem(PurchaseReturnWaybillFormState data, int index) async {
    final form = await context.pushRoute<PurchaseReturnWaybillFormState>(
      PurchaseReturnWaybillFormRoute(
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
    ref.listen(purchaseReturnWaybillHeaderControllerProvider, (_, __) {});
    ref.listen(currentCurrencyProvider, (_, __) {});

    ref.easyListen(
      purchaseReturnWaybillMutationProvider,
      whenData: (_) {
        context.pop();
      },
    );

    ref.listen(
      purchaseReturnWaybillHeaderControllerProvider.select(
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
          ref
              .read(purchaseReturnWaybillMutationProvider.notifier)
              .create(request);
        },
      ),
      children: DocumentIndexedPage.values
          .map(
            (page) => switch (page) {
              DocumentIndexedPage.header => _renderHeaderView(),
              DocumentIndexedPage.basket => Consumer(
                builder: (_, WidgetRef ref, __) {
                  final forms = ref.watch(
                    purchaseReturnWaybillHeaderControllerProvider.select(
                      (state) => state.forms,
                    ),
                  );
                  return DocumentBasketView<PurchaseReturnWaybillFormState>(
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
          purchaseReturnWaybillHeaderControllerProvider.select(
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
                        purchaseReturnWaybillHeaderControllerProvider.select(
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
                        purchaseReturnWaybillHeaderControllerProvider.select(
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
                        purchaseReturnWaybillHeaderControllerProvider.select(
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
