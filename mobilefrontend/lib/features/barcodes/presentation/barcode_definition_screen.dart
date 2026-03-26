import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_library/ui_library.dart';
import 'package:vaps_erp/app/router/app_router.gr.dart';
import 'package:vaps_erp/core/extensions/widget_ref_extension.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/utils/validation/required_validator.dart';
import 'package:vaps_erp/core/utils/validation/value_validator.dart';
import 'package:vaps_erp/features/barcodes/data/dtos/barcode_request.dart';
import 'package:vaps_erp/features/barcodes/presentation/providers/get_barcode_stocks_provider.dart';
import 'package:vaps_erp/features/barcodes/presentation/providers/get_barcode_units_provider.dart';
import 'package:vaps_erp/features/barcodes/presentation/providers/barcodes_provider.dart';
import 'package:vaps_erp/features/colors/domain/color_entity.dart';
import 'package:vaps_erp/features/colors/presentation/colors/color_definitions_screen.dart';
import 'package:vaps_erp/features/colors/presentation/colors/color_provider.dart';
import 'package:vaps_erp/features/definition_cards/presentation/group_definition_view_builder.dart';
import 'package:vaps_erp/features/definition_cards/presentation/sizes/get_sizes_provider.dart';
import 'package:vaps_erp/features/products/domain/entities/product_short.dart';
import 'package:vaps_erp/features/products/presentation/components/product_groups_sheet.dart';
import 'package:vaps_erp/features/shared/appbar/modal_appbar.dart';
import 'package:vaps_erp/features/shared/check_circle_indocator.dart';
import 'package:vaps_erp/features/shared/controllers/enum_editing_controller.dart';
import 'package:vaps_erp/features/shared/popups/entry_popup.dart';
import 'package:vaps_erp/features/shared/paged_sliver_list_listener.dart';
import 'package:vaps_erp/features/shared/show_snack_event.dart';

import '../domain/barcode.dart';

@RoutePage()
class BarcodeDefinitionScreen extends ConsumerStatefulWidget {
  const BarcodeDefinitionScreen({super.key});

  @override
  ConsumerState<BarcodeDefinitionScreen> createState() =>
      _BarcodeDefinitionScreenState();
}

class _BarcodeDefinitionScreenState
    extends ConsumerState<BarcodeDefinitionScreen> {
  final TextEditingController _searchContorller = TextEditingController();

  @override
  void dispose() {
    super.dispose();
    _searchContorller.dispose();
  }

  static final String _routeName = 'BarcodesDefinitionSheet';

  @override
  Widget build(BuildContext context) {
    ref.easyListen(
      getBarcodeByIdProvider,
      whenData: (barcode) {
        if (barcode != null) {
          openBlurredDialog(
            context,
            routeSettings: RouteSettings(name: _routeName),
            child: _DialogFormFields(
              barcode: barcode,
            ),
          );
        }
      },
    );

    ref.easyListen(
      barcodeEditProvider,
      whenData: (_) async {
        context.pop();
        if (context.mounted) {
          openSnackEventSuccess(
            context,
            messageText: 'Completed successfully',
          );
        }
      },
    );

    return DefinitionViewBuilder<Barcode>(
      title: const Text('Barcodes'),
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      searchController: _searchContorller,
      itemCountListenable: (ref) {
        return ref
            .watch(
              getBarcodesProvider((
                query: _searchContorller.text,
                page: 0,
              )),
            )
            .whenData((data) => data.pagination.totalElements);
      },
      pageListenable: (ref, page) {
        return ref.watch(
          getBarcodesProvider((
            page: page,
            query: _searchContorller.text,
          )),
        );
      },
      itemBuilder: (context, ref, barcode) {
        return _buildCardListTile(barcode, context);
      },
      onFabTap: () {
        openBlurredDialog(
          context,
          routeSettings: RouteSettings(name: _routeName),
          child: const _DialogFormFields(),
        );
      },
    );
  }

  Card _buildCardListTile(Barcode barcode, BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Card(
      clipBehavior: Clip.antiAlias,
      elevation: 0,
      margin: EdgeInsets.zero,
      child: ListTile(
        title: Text(barcode.barcode),
        onTap: () =>
            ref.read(getBarcodeByIdProvider.notifier).getById(barcode.id),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Stock: ${barcode.stock.name}'),
            Text(
              barcode.unit.name,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
        trailing: barcode.auditable.deleted
            ? Badge(
                backgroundColor: theme.colorScheme.error,
              )
            : null,
      ),
    );
  }
}

class _DialogFormFields extends ConsumerStatefulWidget {
  const _DialogFormFields({this.barcode});
  final Barcode? barcode;

  @override
  ConsumerState<_DialogFormFields> createState() => _CreateFormFieldsState();
}

class _CreateFormFieldsState extends ConsumerState<_DialogFormFields> {
  final TextEditingController _barcodeController = TextEditingController();
  late final EnumEditingController<BarcodeType> _barcodeTypeController;
  final FieldOptionController _stockController = FieldOptionController();
  final FieldOptionController _unitController = FieldOptionController();
  final FieldOptionController _colorController = FieldOptionController();
  final FieldOptionController _sizeController = FieldOptionController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  late final bool isEdit = widget.barcode != null;

  late final matchingRequest = BarcodeRequest(
    stockId: widget.barcode!.stock.id,
    barcode: widget.barcode!.barcode,
    barcodeType: widget.barcode!.barcodeType.code,
    unitId: widget.barcode!.unit.id,
    sizeId: widget.barcode!.size?.id,
    colorId: widget.barcode!.color?.id,
  );

  @override
  void initState() {
    super.initState();
    _barcodeTypeController = EnumEditingController<BarcodeType>(
      initialValue: BarcodeType.ean13,
      textFormat: (type) => type.name.toUpperCase(),
    );

    _setFormValuesFromExisting();
  }

  void _setFormValuesFromExisting() {
    if (isEdit) {
      final Barcode barcode = widget.barcode!;
      _barcodeController.text = barcode.barcode;
      _barcodeTypeController.setEnum = barcode.barcodeType;
      _stockController.state = barcode.stock;
      _unitController.state = barcode.unit;
      _sizeController.state = barcode.size;
      _colorController.state = barcode.color;
    }
  }

  @override
  void dispose() {
    super.dispose();
    _stockController.dispose();
    _barcodeTypeController.dispose();
    _unitController.dispose();
    _colorController.dispose();
    _sizeController.dispose();
    _barcodeController.dispose();
  }

  void onCreate() {
    if (_formKey.currentState!.validate()) {
      final request = BarcodeRequest(
        barcode: _barcodeController.text,
        barcodeType: _barcodeTypeController.getEnum!.code,
        stockId: _stockController.state!.id,
        unitId: _unitController.state!.id,
        colorId: _colorController.state?.id,
        sizeId: _sizeController.state?.id,
      );

      if (isEdit) {
        if (request == matchingRequest) return;
      }

      ref.read(barcodeEditProvider.notifier).create(request);
    }
  }

  void onDelete() {
    ref.read(barcodeEditProvider.notifier).delete(widget.barcode!.id);
  }

  @override
  Widget build(BuildContext context) {
    return EntryDialog(
      dialogType: !isEdit ? EntryDialogType.create : EntryDialogType.edit,
      title: !isEdit ? "New Barcode" : "Edit Barcode",
      onConfirm: () => !isEdit ? onCreate() : () {},
      onDismiss: () => !isEdit ? context.pop() : onDelete(),
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            _BarcodeNameField(controller: _barcodeController, autofocus: false),
            BarcodeTypeField(controller: _barcodeTypeController),
            _StockSelectionField(controller: _stockController),
            ValueListenableBuilder(
              valueListenable: _stockController,
              builder: (context, value, child) {
                return _UnitSelectionField(
                  isActive: _stockController.state != null,
                  controller: _unitController,
                  stockId: _stockController.state?.id,
                );
              },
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

class _BarcodeNameField extends StatelessWidget {
  const _BarcodeNameField({
    required this.controller,
    this.autofocus = false,
  });

  final TextEditingController controller;
  final bool autofocus;

  void onScanBarcode(BuildContext context) async {
    final barcode = await context.pushRoute<String>(
      const BarcodeScannerRoute(),
    );

    if (barcode != null) {
      controller.text = barcode;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 6, 20, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            spacing: 10,
            children: [
              Text(
                'Barcode',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  height: 1,
                ),
              ),
              InfoPopup(
                icon: Icon(
                  Icons.info_outline,
                  size: 20,
                ),
                content: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Click the icon next to the title to generate a barcode.You can also enter a number (e.g., 9) — the barcode will then be generated starting from that value.',
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8.0),
          AutoTextField(
            controller: controller,
            autofocus: autofocus,
            decoration: InputDecoration(
              hintText: 'Enter barcode',
              suffixIcon: IconButton(
                icon: const Icon(
                  Icons.qr_code_scanner,
                ),
                onPressed: () => onScanBarcode(context),
              ),
            ),
            validator: ValueValidator.combine([
              RequiredValidator.localized(context),
            ]),
          ),
        ],
      ),
    );
  }
}

class BarcodeTypeField extends StatelessWidget {
  const BarcodeTypeField({
    super.key,
    required this.controller,
  });

  final EnumEditingController<BarcodeType> controller;

  void onSelection(BuildContext context) async {
    openModalSelection<BarcodeType>(
      context: context,
      isScrollControlled: true,
      builder: (context) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ModalAppBar(
            title: 'Select Barcode Type',
            onClose: () => context.pop(),
          ),
          const Divider(height: 0),
          Flexible(
            child: ListView.separated(
              padding: EdgeInsets.only(
                bottom: MediaQuery.viewPaddingOf(context).bottom,
              ),
              itemCount: BarcodeType.values.length,
              shrinkWrap: true,
              separatorBuilder: (_, __) => const Divider(height: 0),
              itemBuilder: (context, index) {
                final item = BarcodeType.values[index];
                final name = item.name.toUpperCase();
                return ListTile(
                  title: Text(name),
                  trailing: CheckCircleIndicator(
                    isSelected: controller.text == name,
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

      onSelection: (selected) => controller.setEnum = selected,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 6, 20, 8),
      child: LabeledField(
        label: 'Select barcode type',
        child: GestureDetector(
          onTap: () => onSelection(context),
          child: AutoTextField(
            controller: controller,
            ignorePointers: true,
            validator: ValueValidator.combine([
              RequiredValidator.localized(context),
            ]),
            decoration: const InputDecoration(
              hintText: 'Barcode type',
              suffixIcon: Icon(Icons.arrow_drop_down),
            ),
          ),
        ),
      ),
    );
  }
}

class _StockSelectionField extends StatelessWidget {
  const _StockSelectionField({required this.controller});

  final FieldOptionController controller;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 6, 20, 8),
      child: LabeledField(
        label: 'Select stock',
        child: GestureDetector(
          onTap: () => _openModal(context),
          child: AutoTextField(
            controller: controller,
            ignorePointers: true,
            validator: ValueValidator.combine([
              RequiredValidator.localized(context),
            ]),
            decoration: const InputDecoration(
              hintText: 'Stock',
              suffixIcon: Icon(Icons.arrow_drop_down),
            ),
          ),
        ),
      ),
    );
  }

  void _openModal(BuildContext context) {
    openModalSelection<NameRef>(
      selectionDelay: const Duration(milliseconds: 300),
      context: context,
      onSelection: (value) => controller.state = value,
      isScrollControlled: true,
      routeName: 'BarcodeStockSheet',
      builder: _buildModal,
    );
  }

  Widget _buildModal(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return SearchableSheetBuilder(
      contentBuilder: (query) => PagedListBuilderListener<ProductShort>(
        itemCountListenable: (ref) {
          return ref
              .watch(
                getBarcodeStocksProvider((
                  page: 0,
                  query: query,
                )),
              )
              .whenData(
                (data) => data.pagination.totalElements,
              );
        },
        pageListenable: (ref, page) {
          return ref.watch(
            getBarcodeStocksProvider(
              (
                page: page,
                query: query,
              ),
            ),
          );
        },
        itemBuilder: (context, ref, stock) {
          return ListTile(
            title: Text(stock.name),
            subtitle: Text(stock.code),
            trailing: CheckCircleIndicator(
              isSelected: controller.text == stock.name,
            ),
            onTap: () {
              context.pop(NameRef(id: stock.id, name: stock.name));
            },
          );
        },
        separatorBuilder: (_, __) => const Divider(height: 0),
        paginationLoading: () => SizedBox(
          height: 40,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: theme.colorScheme.surface,
            ),
          ),
        ),
        error: (e, st) => SliverFillRemaining(
          child: Center(
            child: Text('Error: $e'),
          ),
        ),
        loading: () {
          return const SliverFillRemaining(
            child: Center(
              child: BlinkingLoading(),
            ),
          );
        },
      ),
    );
  }
}

class _UnitSelectionField extends StatelessWidget {
  const _UnitSelectionField({
    required this.controller,
    required this.isActive,
    this.stockId,
  });

  final FieldOptionController controller;
  final bool isActive;
  final String? stockId;

  void _openModal(BuildContext context) => openModalSelection<NameRef>(
    context: context,
    isScrollControlled: false,
    builder: (context) {
      return _UnitSelectionContent(
        controller: controller,
        stockId: stockId!,
      );
    },
    onSelection: (selected) => controller.state = selected,
  );

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 6, 20, 8),
      child: LabeledField(
        label: 'Select Unit',
        child: Builder(
          builder: (context) {
            return GestureDetector(
              onTap: isActive ? () => _openModal(context) : null,
              child: AutoTextField(
                controller: controller,
                ignorePointers: true,
                enabled: isActive,
                validator: ValueValidator.combine([
                  RequiredValidator.localized(context),
                ]),
                decoration: InputDecoration(
                  hintText: 'Unit',
                  hintStyle: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                  ),
                  suffixIcon: Icon(
                    Icons.arrow_drop_down,
                    color: isActive
                        ? null
                        : theme.colorScheme.onSurface.withValues(alpha: 0.3),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _UnitSelectionContent extends ConsumerWidget {
  const _UnitSelectionContent({
    required this.controller,
    required this.stockId,
  });

  final FieldOptionController controller;
  final String stockId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncUnits = ref.watch(
      getBarcodeUnitsProvider(stockId),
    );

    return SizedBox(
      height: 400,
      child: asyncUnits.when(
        data: (data) {
          return Column(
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
                  itemCount: data.content.length,
                  shrinkWrap: true,
                  separatorBuilder: (_, __) => const Divider(height: 0),
                  itemBuilder: (context, index) {
                    final item = data.content[index];
                    final name = item.name;
                    return ListTile(
                      title: Text(name),
                      trailing: CheckCircleIndicator(
                        isSelected: controller.text == name,
                      ),
                      onTap: () {
                        context.pop(item);
                      },
                    );
                  },
                ),
              ),
            ],
          );
        },
        error: (e, st) {
          return Center(
            child: Text('Error: $e'),
          );
        },
        loading: () {
          return const Center(
            child: BlinkingLoading(),
          );
        },
      ),
    );
  }
}

class ColorSelectionField extends StatelessWidget {
  const ColorSelectionField({super.key, required this.controller});

  final FieldOptionController controller;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 6, 0, 8),
      child: LabeledField(
        label: 'Select color',
        child: GestureDetector(
          onTap: () => _openModal(context),
          child: AutoTextField(
            controller: controller,
            ignorePointers: true,
            decoration: const InputDecoration(
              hintText: 'Color',
              suffixIcon: Icon(Icons.arrow_drop_down),
            ),
          ),
        ),
      ),
    );
  }

  void _openModal(BuildContext context) {
    openModalSelection<NameRef>(
      selectionDelay: const Duration(milliseconds: 300),
      context: context,
      onSelection: (value) => controller.state = value,
      isScrollControlled: true,
      routeName: 'BarcodeColorSheet',
      builder: _buildModal,
    );
  }

  Widget _buildModal(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return SearchableSheetBuilder(
      contentBuilder: (query) => PagedListBuilderListener<ColorEntity>(
        itemCountListenable: (ref) {
          return ref
              .watch(
                getColorsProvider((
                  page: 0,
                  query: query,
                )),
              )
              .whenData(
                (data) => data.pagination.totalElements,
              );
        },
        pageListenable: (ref, page) {
          return ref.watch(
            getColorsProvider(
              (
                page: page,
                query: query,
              ),
            ),
          );
        },
        itemBuilder: (context, ref, color) {
          return ListTile(
            leading: HexColorIndicator(hexCode: color.hexCode),
            title: Text(color.name),
            subtitle: color.hexCode != null ? Text(color.hexCode!) : null,
            trailing: CheckCircleIndicator(
              isSelected: controller.text == color.name,
            ),
            onTap: () {
              context.pop(NameRef(id: color.id, name: color.name));
            },
          );
        },
        separatorBuilder: (_, __) => const Divider(height: 0),
        paginationLoading: () => SizedBox(
          height: 40,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: theme.colorScheme.surface,
            ),
          ),
        ),
        error: (e, st) => SliverFillRemaining(
          child: Center(
            child: Text('Error: $e'),
          ),
        ),
        loading: () {
          return const SliverFillRemaining(
            child: Center(
              child: BlinkingLoading(),
            ),
          );
        },
      ),
    );
  }
}

class SizeSelectionField extends StatelessWidget {
  const SizeSelectionField({required this.controller});

  final FieldOptionController controller;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(0, 6, 20, 8),
      child: LabeledField(
        label: 'Select size',
        child: GestureDetector(
          onTap: () => _openModal(context),
          child: AutoTextField(
            controller: controller,
            ignorePointers: true,
            decoration: const InputDecoration(
              hintText: 'Size',
              suffixIcon: Icon(Icons.arrow_drop_down),
            ),
          ),
        ),
      ),
    );
  }

  void _openModal(BuildContext context) {
    openModalSelection<NameRef>(
      selectionDelay: const Duration(milliseconds: 300),
      context: context,
      onSelection: (value) => controller.state = value,
      isScrollControlled: true,
      routeName: 'BarcodeSizeSheet',
      builder: _buildModal,
    );
  }

  Widget _buildModal(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return SearchableSheetBuilder(
      contentBuilder: (query) => PagedListBuilderListener<NameRef>(
        itemCountListenable: (ref) {
          return ref
              .watch(
                getSizesProvider((
                  page: 0,
                  query: query,
                )),
              )
              .whenData(
                (data) => data.pagination.totalElements,
              );
        },
        pageListenable: (ref, page) {
          return ref.watch(
            getSizesProvider(
              (
                page: page,
                query: query,
              ),
            ),
          );
        },
        itemBuilder: (context, ref, stock) {
          return ListTile(
            title: Text(stock.name),
            trailing: CheckCircleIndicator(
              isSelected: controller.text == stock.name,
            ),
            onTap: () {
              context.pop(stock);
            },
          );
        },
        separatorBuilder: (_, __) => const Divider(height: 0),
        paginationLoading: () => SizedBox(
          height: 40,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: theme.colorScheme.surface,
            ),
          ),
        ),
        error: (e, st) => SliverFillRemaining(
          child: Center(
            child: Text('Error: $e'),
          ),
        ),
        loading: () {
          return const SliverFillRemaining(
            child: Center(
              child: BlinkingLoading(),
            ),
          );
        },
      ),
    );
  }
}
