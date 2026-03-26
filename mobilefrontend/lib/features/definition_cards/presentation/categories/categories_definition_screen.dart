import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_library/ui_library.dart';
import 'package:vaps_erp/core/extensions/widget_ref_extension.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/utils/validation/required_validator.dart';
import 'package:vaps_erp/core/utils/validation/value_validator.dart';
import 'package:vaps_erp/features/definition_cards/data/dtos/product_group_request.dart';
import 'package:vaps_erp/features/definition_cards/presentation/categories/categories_provider.dart';
import 'package:vaps_erp/features/definition_cards/presentation/groups_common_provider.dart';
import 'package:vaps_erp/features/definition_cards/presentation/group_definition_view_builder.dart';
import 'package:vaps_erp/features/definition_cards/presentation/text_form_controller.dart';
import 'package:vaps_erp/features/products/domain/entities/product_group.dart';
import 'package:vaps_erp/features/shared/popups/entry_popup.dart';
import 'package:vaps_erp/features/shared/show_snack_event.dart';

@RoutePage()
class CategoriesDefinitionScreen extends ConsumerStatefulWidget {
  const CategoriesDefinitionScreen({super.key});

  @override
  ConsumerState<CategoriesDefinitionScreen> createState() =>
      _CategoriesDefinitionScreenState();
}

class _CategoriesDefinitionScreenState
    extends ConsumerState<CategoriesDefinitionScreen> {
  final TextFormController _formState = TextFormController();

  @override
  void initState() {
    super.initState();
    _formState.delayedRequestFocus(context);
  }

  static final String _routeName = 'CategoriesDefinitionRoute';

  GroupModifier get _notifier => ref.read(categoryModifierProvider.notifier);

  void _onCreate(String? enteredValue) {
    if (_formState.validate()) {
      _notifier.create(StockGroupCardsRequest.create(enteredValue!));
    }
  }

  void _onDelete(String id) =>
      _notifier.delete(StockGroupCardsRequest.identified(id));

  @override
  void dispose() {
    super.dispose();
    _formState.dispose();
  }

  Widget _buildEntryForm({
    String? initialValue,
    ValueChanged<String>? onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 6, 20, 8),
      child: LabeledField(
        label: 'Enter Name',
        child: Form(
          key: _formState.formKey,
          child: AutoTextField(
            initialValue: initialValue,
            focusNode: _formState.focusNode,
            decoration: const InputDecoration(
              hintText: 'Enter category name',
            ),
            validator: ValueValidator.combine([
              RequiredValidator.localized(context),
            ]),
            onChanged: onChanged,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    ref.easyListen(
      categoryModifierProvider,
      whenData: (_) async {
        context.pop();
        ref.invalidate(getCategoriesProvider);
        if (context.mounted) {
          openSnackEventSuccess(
            context,
            messageText: 'Completed successfully',
          );
        }
      },
    );

    return DefinitionViewBuilder<NameRef>(
      title: const Text('Categories'),
      searchController: _formState.textController,
      itemCountListenable: (ref) {
        return ref
            .watch(
              getCategoriesProvider((
                query: _formState.text,
                page: 0,
              )),
            )
            .whenData((data) => data.pagination.totalElements);
      },
      pageListenable: (ref, page) {
        return ref.watch(
          getCategoriesProvider((
            page: page,
            query: _formState.text,
          )),
        );
      },
      itemBuilder: (context, ref, group) {
        return Card(
          clipBehavior: Clip.antiAlias,
          elevation: 0,
          margin: EdgeInsets.zero,
          child: ListTile(
            onTap: () {
              String? editedValue = group.name;
              openBlurredDialog(
                context,
                routeSettings: RouteSettings(
                  name: _routeName,
                ),
                child: EntryDialog.edit(
                  title: "Edit Category",
                  child: _buildEntryForm(
                    initialValue: editedValue,
                    onChanged: (value) => editedValue = value,
                  ),
                  onConfirm: () {},
                  onDismiss: () => _onDelete(group.id),
                ),
              );
            },

            title: Text(group.name),
          ),
        );
      },
      onFabTap: () {
        String? enteredValue;
        openBlurredDialog(
          context,
          routeSettings: RouteSettings(name: _routeName),
          child: EntryDialog.create(
            title: "New Category",
            onConfirm: () => _onCreate(enteredValue),
            onDismiss: () => context.pop(),
            child: _buildEntryForm(
              onChanged: (value) => enteredValue = value,
            ),
          ),
        );
      },
    );
  }
}
