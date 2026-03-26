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
import 'package:vaps_erp/features/documents/components/save_and_print_buttons.dart';
import 'package:vaps_erp/features/documents/models/form_state_base.dart';
import 'package:vaps_erp/features/documents/models/document_indexed_page.dart';
import 'package:vaps_erp/features/documents/components/document_basket_page_child.dart';
import 'package:vaps_erp/features/documents/components/document_summary_page_child.dart';
import 'package:vaps_erp/features/documents/projects/project_picker_field.dart';
import 'package:vaps_erp/features/documents/responsibility_center/repsonsibility_center_picker_filed.dart';
import 'package:vaps_erp/features/documents/components/document_page_views.dart';
import 'package:vaps_erp/features/sale_management/documents/sale_waybill/presentation/sale_waybill_main_screen.dart';
import 'package:vaps_erp/features/stock_management/documents/inter_warehouse_shipping/presentation/provider/inter_warehouse_shipping_form_controller.dart';
import 'package:vaps_erp/features/stock_management/documents/inter_warehouse_shipping/presentation/provider/inter_warehouse_shipping_header_controller.dart';
import 'package:vaps_erp/features/stock_management/documents/inter_warehouse_shipping/presentation/provider/inter_warehouse_shipping_provider.dart';
import 'package:vaps_erp/features/warehouses/domain/warehouse.dart';

import 'package:vaps_erp/features/warehouses/presentation/warehouse_picker_field.dart';

@RoutePage()
class InterWarehouseShippingMainScreen extends ConsumerStatefulWidget {
  const InterWarehouseShippingMainScreen({super.key});

  @override
  ConsumerState<InterWarehouseShippingMainScreen> createState() =>
      _InterWarehouseShippingMainScreenState();
}

class _InterWarehouseShippingMainScreenState
    extends ConsumerState<InterWarehouseShippingMainScreen> {
  final _formKey = GlobalKey<FormState>();
  final _docSerialController = TextEditingController();
  final _externalDocNoController = TextEditingController();

  InterWarehouseShippingHeaderState get _state =>
      ref.read(interWarehouseShippingHeaderControllerProvider);

  InterWarehouseShippingHeaderController get _controller =>
      ref.read(interWarehouseShippingHeaderControllerProvider.notifier);

  @override
  void dispose() {
    _docSerialController.dispose();
    _externalDocNoController.dispose();

    super.dispose();
  }

  void _onAddItem() async {
    final newForms = await context.pushRoute<List<ProductFormStateBase>>(
      const InterWarehouseShippingCatalogRoute(),
    );

    if (newForms != null) {
      _controller.mergeForms(
        newForms.whereType<InterWarehouseShippingFormState>(),
      );
    }
  }

  void _onTapItem(InterWarehouseShippingFormState data, int index) async {
    final form = await context.pushRoute<InterWarehouseShippingFormState>(
      InterWarehouseShippingFormRoute(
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
    ref.listen(interWarehouseShippingHeaderControllerProvider, (_, __) {});

    ref.easyListen(
      interWarehouseShippingMutationProvider,
      whenData: (_) {
        context.pop();
      },
    );

    return DocumentPageViews(
      nextPageButton: _renderSingleButton(),
      saveButton: SaveAndPrintButtons(
        onPrint: () {},
        onSave: () {
          final request = _state.createRequest();
          ref
              .read(interWarehouseShippingMutationProvider.notifier)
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
                    interWarehouseShippingHeaderControllerProvider.select(
                      (state) => state.forms,
                    ),
                  );
                  return DocumentBasketView<InterWarehouseShippingFormState>(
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
          interWarehouseShippingHeaderControllerProvider.select(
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
                        interWarehouseShippingHeaderControllerProvider.select(
                          (state) => state.forms.isNotEmpty,
                        ),
                      );

                      final selectedToWarehouse = ref.watch(
                        interWarehouseShippingHeaderControllerProvider.select(
                          (state) => state.toWarehouse,
                        ),
                      );

                      final selectedShippingWarehouse = ref.watch(
                        interWarehouseShippingHeaderControllerProvider.select(
                          (state) => state.shippingWarehouse,
                        ),
                      );

                      final selectedWarehouse = ref.watch(
                        interWarehouseShippingHeaderControllerProvider.select(
                          (state) => state.warehouse,
                        ),
                      );

                      return Column(
                        children: [
                          WarehousePickerField(
                            enabled: !hasLine,
                            initialValue: _state.warehouse,
                            onChanged: _controller.setFormWarehouse,
                            disableIds: [
                              selectedToWarehouse?.id,
                              selectedShippingWarehouse?.id,
                            ],
                            labelText: 'Source Warehouse',
                          ),
                          WarehousePickerField(
                            enabled: !hasLine,
                            initialValue: _state.shippingWarehouse,
                            onChanged: _controller.setShippingWarehouse,
                            warehouseType: WarehouseType.transport,
                            disableIds: [
                              selectedWarehouse?.id,
                              selectedToWarehouse?.id,
                            ],
                            labelText: 'Shipping Warehouse',
                          ),
                          WarehousePickerField(
                            enabled: !hasLine,
                            initialValue: _state.toWarehouse,
                            onChanged: _controller.setToWarehouse,
                            disableIds: [
                              selectedWarehouse?.id,
                              selectedShippingWarehouse?.id,
                            ],
                            labelText: 'Target Warehouse',
                          ),
                        ],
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
