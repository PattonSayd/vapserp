import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_library/ui_library.dart';
import 'package:vaps_erp/core/extensions/widget_ref_extension.dart';
import 'package:vaps_erp/core/utils/validation/required_validator.dart';
import 'package:vaps_erp/core/utils/validation/value_validator.dart';
import 'package:vaps_erp/features/definition_cards/presentation/group_definition_view_builder.dart';
import 'package:vaps_erp/features/shared/controllers/enum_editing_controller.dart';
import 'package:vaps_erp/features/shared/popups/entry_popup.dart';
import 'package:vaps_erp/features/shared/radio_selector.dart';
import 'package:vaps_erp/features/shared/show_snack_event.dart';
import 'package:vaps_erp/features/units/domain/unit.dart';
import 'package:vaps_erp/features/units/presentation/units_provider.dart';

@RoutePage()
class UnitsDefinitionScreen extends ConsumerStatefulWidget {
  const UnitsDefinitionScreen({super.key});

  @override
  ConsumerState<UnitsDefinitionScreen> createState() =>
      _UnitsDefinitionScreenState();
}

class _UnitsDefinitionScreenState extends ConsumerState<UnitsDefinitionScreen> {
  final TextEditingController _searchContorller = TextEditingController();

  @override
  void dispose() {
    super.dispose();
    _searchContorller.dispose();
  }

  static final String _routeName = 'UnitsDefinitionRoute';

  @override
  Widget build(BuildContext context) {
    ref.easyListen(
      getUnitByIdProvider,
      whenData: (unit) {
        if (unit != null) {
          openBlurredDialog(
            context,
            routeSettings: RouteSettings(name: _routeName),
            child: _EditFormFields(unit),
          );
        }
      },
    );

    ref.easyListen(
      unitMautationsProvider,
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

    return DefinitionViewBuilder<Unit>(
      title: const Text('Units'),
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      searchController: _searchContorller,
      itemCountListenable: (ref) {
        return ref
            .watch(
              getUnitsProvider((
                query: _searchContorller.text,
                page: 0,
              )),
            )
            .whenData((data) => data.pagination.totalElements);
      },
      pageListenable: (ref, page) {
        return ref.watch(
          getUnitsProvider((
            page: page,
            query: _searchContorller.text,
          )),
        );
      },
      itemBuilder: (context, ref, unit) {
        return _buildCardListTile(unit, context);
      },
      onFabTap: () {
        openBlurredDialog(
          context,
          routeSettings: RouteSettings(name: _routeName),
          child: const _CreateFormFields(),
        );
      },
    );
  }

  Card _buildCardListTile(Unit unit, BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      elevation: 0,
      margin: EdgeInsets.zero,
      child: ListTile(
        onTap: () => ref.read(getUnitByIdProvider.notifier).getById(unit.id),
        title: Text(unit.code),
        subtitle: Text(unit.unitType.localize(context)),
        trailing: unit.auditable.deleted
            ? Badge(
                backgroundColor: Theme.of(context).colorScheme.error,
              )
            : null,
      ),
    );
  }
}

class _CreateFormFields extends ConsumerStatefulWidget {
  const _CreateFormFields();

  @override
  ConsumerState<_CreateFormFields> createState() => _CreateFormFieldsState();
}

class _CreateFormFieldsState extends ConsumerState<_CreateFormFields> {
  final TextEditingController _textController = TextEditingController();
  late final EnumEditingController<UnitType> _typeController;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _typeController = EnumEditingController(
      textFormat: (type) => type.localize(context),
    );
  }

  @override
  void dispose() {
    super.dispose();
    _textController.dispose();
    _typeController.dispose();
  }

  void onCreate() {
    if (_formKey.currentState!.validate()) {
      ref
          .read(unitMautationsProvider.notifier)
          .create(_textController.text.trim(), _typeController.getEnum!.code);
    }
  }

  @override
  Widget build(BuildContext context) {
    return EntryDialog.create(
      title: "New Unit",
      onConfirm: onCreate,
      onDismiss: () => context.pop(),
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            _UnitNameField(textController: _textController, autofocus: true),
            _UnitTypeField(typeController: _typeController),
          ],
        ),
      ),
    );
  }
}

class _UnitNameField extends StatelessWidget {
  const _UnitNameField({
    required this.textController,
    this.autofocus = false,
  });

  final TextEditingController textController;
  final bool autofocus;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 6, 20, 8),
      child: LabeledField(
        label: 'Name',
        child: AutoTextField(
          controller: textController,
          autofocus: autofocus,
          decoration: const InputDecoration(
            hintText: 'Enter unit name',
          ),
          validator: ValueValidator.combine([
            RequiredValidator.localized(context),
          ]),
        ),
      ),
    );
  }
}

class _EditFormFields extends ConsumerStatefulWidget {
  const _EditFormFields(this.unit);

  final Unit unit;

  @override
  ConsumerState<_EditFormFields> createState() => _EditFormFieldsState();
}

class _EditFormFieldsState extends ConsumerState<_EditFormFields> {
  late final TextEditingController _textController;
  late final EnumEditingController<UnitType> _typeController;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    _typeController = EnumEditingController(initialValue: widget.unit.unitType);
    _textController = TextEditingController(text: widget.unit.code);

    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
    _textController.dispose();
    _typeController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return EntryDialog.edit(
      title: "Edir Unit",
      onConfirm: () {},
      onDismiss: () =>
          ref.read(unitMautationsProvider.notifier).delete(widget.unit.id),
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            _UnitNameField(textController: _textController),
            _UnitTypeField(typeController: _typeController),
          ],
        ),
      ),
    );
  }
}

class _UnitTypeField extends StatelessWidget {
  const _UnitTypeField({
    required EnumEditingController<UnitType> typeController,
  }) : _typeController = typeController;

  final EnumEditingController<UnitType> _typeController;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 6, 20, 8),
      child: LabeledField(
        label: 'Select unit type',
        child: ListenableBuilder(
          // TODO remove if not needed
          listenable: _typeController,
          builder: (context, child) {
            return GestureDetector(
              onTap: () async {
                openModalSelection<UnitType>(
                  context: context,
                  isScrollControlled: true,
                  builder: (context) => RadioSelector<UnitType>(
                    appBarTitle: 'Select Unit Type',
                    items: UnitType.values,
                    initialValue: _typeController.getEnum,
                    titleBuilder: (title) => Text(title.localize(context)),
                  ),
                  onSelection: (selected) => _typeController.setEnum = selected,
                );
              },
              child: AutoTextField(
                controller: _typeController,
                ignorePointers: true,
                validator: ValueValidator.combine([
                  RequiredValidator.localized(context),
                ]),
                decoration: const InputDecoration(
                  hintText: 'Unit type',
                  suffixIcon: Icon(Icons.arrow_drop_down),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
