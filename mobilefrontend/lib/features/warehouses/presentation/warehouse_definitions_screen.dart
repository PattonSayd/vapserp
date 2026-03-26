import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_library/ui_library.dart';
import 'package:vaps_erp/app/router/app_router.gr.dart';
import 'package:vaps_erp/core/extensions/widget_ref_extension.dart';
import 'package:vaps_erp/core/utils/validation/required_validator.dart';
import 'package:vaps_erp/core/utils/validation/value_validator.dart';
import 'package:vaps_erp/features/definition_cards/presentation/group_definition_view_builder.dart';
import 'package:vaps_erp/features/shared/appbar/modal_appbar.dart';
import 'package:vaps_erp/features/shared/check_circle_indocator.dart';
import 'package:vaps_erp/features/shared/controllers/enum_editing_controller.dart';
import 'package:vaps_erp/features/shared/popups/entry_popup.dart';
import 'package:vaps_erp/features/shared/show_snack_event.dart';
import 'package:vaps_erp/features/warehouses/data/dtos/warehouse_request.dart';
import 'package:vaps_erp/features/warehouses/domain/warehouse.dart';
import 'package:vaps_erp/features/warehouses/presentation/providers/edit_warehouse_provider.dart';
import 'package:vaps_erp/features/warehouses/presentation/providers/get_warehouse_provider.dart';

@RoutePage()
class WarehouseDefinitionsScreen extends ConsumerStatefulWidget {
  const WarehouseDefinitionsScreen({super.key});

  static final route = AutoRoute(
    page: WarehouseDefinitionsRoute.page,
    path: '/warehouse-definitions',
  );

  @override
  ConsumerState<WarehouseDefinitionsScreen> createState() =>
      _WarehouseDefinitionsScreenState();
}

class _WarehouseDefinitionsScreenState
    extends ConsumerState<WarehouseDefinitionsScreen> {
  final TextEditingController _searchContorller = TextEditingController();

  @override
  void dispose() {
    super.dispose();
    _searchContorller.dispose();
  }

  static final String _routeName = 'WarehouseDefinitionsSheet';

  @override
  Widget build(BuildContext context) {
    ref.easyListen(
      getWarehouseByIdProvider,
      whenData: (warehouse) {
        if (warehouse != null) {
          openBlurredDialog(
            context,
            routeSettings: RouteSettings(name: _routeName),
            child: _DialogFormFields(
              warehouse: warehouse,
            ),
          );
        }
      },
    );

    ref.easyListen(
      editWarehouseProvider,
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

    return DefinitionViewBuilder<Warehouse>(
      title: const Text('Warehouses'),
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      searchController: _searchContorller,
      itemCountListenable: (ref) {
        return ref
            .watch(
              getWarehousesProvider((
                query: _searchContorller.text,
                page: 0,
              )),
            )
            .whenData((data) => data.pagination.totalElements);
      },
      pageListenable: (ref, page) {
        return ref.watch(
          getWarehousesProvider((
            page: page,
            query: _searchContorller.text,
          )),
        );
      },
      itemBuilder: (context, ref, warehouse) {
        return _buildCardListTile(warehouse, context);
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

  Card _buildCardListTile(Warehouse warehouse, BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Card(
      clipBehavior: Clip.antiAlias,
      elevation: 0,
      margin: EdgeInsets.zero,
      child: ListTile(
        title: Text(warehouse.name),
        onTap: () =>
            ref.read(getWarehouseByIdProvider.notifier).getById(warehouse.id),
        subtitle: Text(warehouse.type.localize(context)),
        trailing: warehouse.auditable.deleted
            ? Badge(
                backgroundColor: theme.colorScheme.error,
              )
            : null,
      ),
    );
  }
}

class _DialogFormFields extends ConsumerStatefulWidget {
  const _DialogFormFields({this.warehouse});
  final Warehouse? warehouse;

  @override
  ConsumerState<_DialogFormFields> createState() => _DialogFormFieldsState();
}

class _DialogFormFieldsState extends ConsumerState<_DialogFormFields> {
  final TextEditingController _nameController = TextEditingController();
  late final EnumEditingController<WarehouseType> _typeController;
  final FieldOptionController _respCenterIdController = FieldOptionController();
  final TextEditingController _telNumberController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _latController = TextEditingController();
  final TextEditingController _lngController = TextEditingController();
  final TextEditingController _totalAreaController = TextEditingController();
  final TextEditingController _totalValueController = TextEditingController();
  late final EnumEditingController<WarehousePolicy> _warehouseEnumController;

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  late final bool isEdit = widget.warehouse != null;

  @override
  void initState() {
    super.initState();
    _typeController = EnumEditingController<WarehouseType>(
      initialValue: WarehouseType.main,
      textFormat: (type) => type.localize(context),
    );

    _warehouseEnumController = EnumEditingController<WarehousePolicy>(
      initialValue: WarehousePolicy.continuex,
      textFormat: (type) => type.localize(context),
    );

    _setFormValuesFromExisting();
  }

  void _setFormValuesFromExisting() {
    if (isEdit) {
      final Warehouse warehouse = widget.warehouse!;
      _nameController.text = warehouse.name;
      _typeController.setEnum = warehouse.type;
      _respCenterIdController.state = warehouse.responsibilityCenter;
      _telNumberController.text = warehouse.telNumber ?? '';
      _addressController.text = warehouse.address ?? '';
      _latController.text = warehouse.latitude ?? '';
      _lngController.text = warehouse.longitude ?? '';
      _totalAreaController.text = warehouse.totalArea.toString();
      _totalValueController.text = warehouse.totalVolume.toString();
      _warehouseEnumController.setEnum = warehouse.warehousePolicy;
    }
  }

  @override
  void dispose() {
    super.dispose();
    _nameController.dispose();
    _typeController.dispose();
    _respCenterIdController.dispose();
    _telNumberController.dispose();
    _addressController.dispose();
    _latController.dispose();
    _lngController.dispose();
    _totalAreaController.dispose();
    _totalValueController.dispose();
    _warehouseEnumController.dispose();
  }

  void onCreate() {
    if (_formKey.currentState!.validate()) {
      final request = WarehouseRequest(
        name: _nameController.text.trim(),
        type: _typeController.getEnum!.code,
        respCenterId: _respCenterIdController.state?.id,
        telNumber: _telNumberController.text.trim(),
        address: _addressController.text.trim(),
        latitude: _latController.text.trim(),
        longitude: _lngController.text.trim(),
        totalArea: double.tryParse(_totalAreaController.text.trim()) ?? 0.0,
        totalVolume: double.tryParse(_totalValueController.text.trim()) ?? 0.0,
        warehouseEnum: _warehouseEnumController.getEnum!.code,
      );

      if (isEdit) return; // TODO patch

      ref.read(editWarehouseProvider.notifier).create(request);
    }
  }

  void onDelete() {
    ref.read(editWarehouseProvider.notifier).delete(widget.warehouse!.id);
  }

  @override
  Widget build(BuildContext context) {
    return EntryDialog(
      dialogType: !isEdit ? EntryDialogType.create : EntryDialogType.edit,
      title: !isEdit ? "New Warehouse" : "Edit Warehouse",
      onConfirm: () => !isEdit ? onCreate() : () {},
      onDismiss: () => !isEdit ? context.pop() : onDelete(),
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            _NameField(controller: _nameController),
            _TypeField(controller: _typeController),
            _FakeField(controller: _respCenterIdController),
            _TelNumberField(controller: _telNumberController),
            _AddressField(controller: _addressController),
            Row(
              mainAxisSize: MainAxisSize.min,
              spacing: 10,
              children: [
                Expanded(
                  child: _LatitudeField(
                    controller: _latController,
                  ),
                ),
                Expanded(
                  child: _LongitudeField(
                    controller: _lngController,
                  ),
                ),
              ],
            ),
            _TotalAreaField(controller: _totalAreaController),
            _TotalValumeField(controller: _totalValueController),
            _WarehouseEnumField(controller: _warehouseEnumController),
          ],
        ),
      ),
    );
  }
}

class _NameField extends StatelessWidget {
  const _NameField({
    required this.controller,
  });

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 6, 20, 8),
      child: LabeledField(
        label: 'Name',
        child: AutoTextField(
          controller: controller,
          useClearAction: true,
          decoration: const InputDecoration(
            hintText: 'Enter name',
          ),
          validator: ValueValidator.combine([
            RequiredValidator.localized(context),
          ]),
        ),
      ),
    );
  }
}

// TODO implement
class _FakeField extends StatelessWidget {
  const _FakeField({
    required this.controller,
  });

  final FieldOptionController controller;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 6, 20, 8),
      child: LabeledField(
        label: 'Responsibility Center',
        child: AutoTextField(
          controller: controller,
          useClearAction: true,
          ignorePointers: true,
          decoration: const InputDecoration(
            hintText: 'Enter responsibility center',
          ),
        ),
      ),
    );
  }
}

class _TypeField extends StatelessWidget {
  const _TypeField({
    required this.controller,
  });

  final EnumEditingController<WarehouseType> controller;

  void onSelection(BuildContext context) async {
    openModalSelection<WarehouseType>(
      context: context,
      isScrollControlled: true,
      builder: (context) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ModalAppBar(
            title: 'Select Warehouse Type',
            onClose: () => context.pop(),
          ),
          const Divider(height: 0),
          Flexible(
            child: ListView.separated(
              padding: EdgeInsets.only(
                bottom: MediaQuery.viewPaddingOf(context).bottom,
              ),
              itemCount: WarehouseType.values.length,
              shrinkWrap: true,
              separatorBuilder: (_, __) => const Divider(height: 0),
              itemBuilder: (context, index) {
                final item = WarehouseType.values[index];
                final name = item.localize(context);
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

class _TelNumberField extends StatelessWidget {
  const _TelNumberField({
    required this.controller,
  });

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 6, 20, 8),
      child: LabeledField(
        label: 'Telephone Number',
        child: AutoTextField(
          controller: controller,
          useClearAction: true,
          keyboardType: TextInputType.phone,
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp(r'[0-9+]')),
          ],
          decoration: const InputDecoration(
            hintText: 'Enter number',
          ),
        ),
      ),
    );
  }
}

class _AddressField extends StatelessWidget {
  const _AddressField({
    required this.controller,
  });

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 6, 20, 8),
      child: LabeledField(
        label: 'Address',
        child: AutoTextField(
          controller: controller,
          keyboardType: TextInputType.streetAddress,
          useClearAction: true,
          decoration: const InputDecoration(
            hintText: 'Enter address',
          ),
        ),
      ),
    );
  }
}

class _LatitudeField extends StatelessWidget {
  const _LatitudeField({
    required this.controller,
  });

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 6, 0, 8),
      child: LabeledField(
        label: 'Latitude',
        child: AutoTextField(
          controller: controller,
          inputFormatters: [decimalFormatter4Digits],
          keyboardType: const TextInputType.numberWithOptions(
            decimal: true,
          ),
          useClearAction: true,
          decoration: const InputDecoration(
            hintText: 'Enter latitude',
          ),
        ),
      ),
    );
  }
}

class _LongitudeField extends StatelessWidget {
  const _LongitudeField({
    required this.controller,
  });

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(0, 6, 20, 8),
      child: LabeledField(
        label: 'Longitude',
        child: AutoTextField(
          controller: controller,
          inputFormatters: [decimalFormatter4Digits],
          keyboardType: const TextInputType.numberWithOptions(
            decimal: true,
          ),
          useClearAction: true,
          decoration: const InputDecoration(
            hintText: 'Enter longitude',
          ),
        ),
      ),
    );
  }
}

class _TotalAreaField extends StatelessWidget {
  const _TotalAreaField({
    required this.controller,
  });

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 6, 20, 8),
      child: LabeledField(
        label: 'Total Area',
        child: AutoTextField(
          controller: controller,
          inputFormatters: [decimalFormatter4Digits],
          keyboardType: const TextInputType.numberWithOptions(
            decimal: true,
          ),
          useClearAction: true,
          decoration: const InputDecoration(
            hintText: 'Enter total area',
          ),
        ),
      ),
    );
  }
}

class _TotalValumeField extends StatelessWidget {
  const _TotalValumeField({
    required this.controller,
  });

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 6, 20, 8),
      child: LabeledField(
        label: 'Total Volume',
        child: AutoTextField(
          controller: controller,
          inputFormatters: [decimalFormatter4Digits],
          keyboardType: const TextInputType.numberWithOptions(
            decimal: true,
          ),
          useClearAction: true,
          decoration: const InputDecoration(
            hintText: 'Enter total volume',
          ),
        ),
      ),
    );
  }
}

class _WarehouseEnumField extends StatelessWidget {
  const _WarehouseEnumField({
    required this.controller,
  });

  final EnumEditingController<WarehousePolicy> controller;

  void onSelection(BuildContext context) async {
    openModalSelection<WarehousePolicy>(
      context: context,
      isScrollControlled: true,
      builder: (context) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ModalAppBar(
            title: 'Select Movement type',
            onClose: () => context.pop(),
          ),
          const Divider(height: 0),
          Flexible(
            child: ListView.separated(
              padding: EdgeInsets.only(
                bottom: MediaQuery.viewPaddingOf(context).bottom,
              ),
              itemCount: WarehouseType.values.length,
              shrinkWrap: true,
              separatorBuilder: (_, __) => const Divider(height: 0),
              itemBuilder: (context, index) {
                final item = WarehousePolicy.values[index];
                final name = item.localize(context);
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
        label: 'Select Movement type',
        child: GestureDetector(
          onTap: () => onSelection(context),
          child: AutoTextField(
            controller: controller,
            ignorePointers: true,
            decoration: const InputDecoration(
              hintText: 'Movement type',
              suffixIcon: Icon(Icons.arrow_drop_down),
            ),
          ),
        ),
      ),
    );
  }
}
