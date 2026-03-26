import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_library/ui_library.dart';
import 'package:vaps_erp/core/extensions/widget_ref_extension.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/utils/validation/required_validator.dart';
import 'package:vaps_erp/core/utils/validation/value_validator.dart';
import 'package:vaps_erp/features/colors/presentation/colors/color_provider.dart';
import 'package:vaps_erp/features/colors/domain/color_entity.dart';
import 'package:vaps_erp/features/colors/presentation/color_groups/get_color_groups_provider.dart';
import 'package:vaps_erp/features/definition_cards/presentation/group_definition_view_builder.dart';
import 'package:vaps_erp/features/definition_cards/presentation/text_form_controller.dart';
import 'package:vaps_erp/features/products/domain/entities/product_group.dart';
import 'package:vaps_erp/features/products/presentation/components/product_groups_sheet.dart';
import 'package:vaps_erp/features/products/presentation/main_groups/main_group_filters_provider.dart';
import 'package:vaps_erp/features/shared/checkbox_list_tile_listener.dart';
import 'package:vaps_erp/features/shared/popups/entry_popup.dart';
import 'package:vaps_erp/features/shared/paged_sliver_list_listener.dart';

@RoutePage()
class ColorGroupsDefinitionScreen extends ConsumerStatefulWidget {
  const ColorGroupsDefinitionScreen({super.key});

  @override
  ConsumerState<ColorGroupsDefinitionScreen> createState() =>
      _ColorGroupsDefinitionScreenState();
}

class _ColorGroupsDefinitionScreenState
    extends ConsumerState<ColorGroupsDefinitionScreen> {
  final TextFormController _formState = TextFormController();

  @override
  void initState() {
    super.initState();
    _formState.delayedRequestFocus(context);
  }

  static final String _routeName = 'ColorGroupsDefinitionRoute';

  // GroupModifier get _notifier => ref.read(colorGroupsModifierProvider.notifier);

  void _onCreate(String? enteredValue) {
    if (_formState.validate()) {
      // _notifier.create(GroupCreateRequest.named(enteredValue!));
    }
  }

  // void onDelete(String id) =>
  //     notifier.delete(GroupCreateRequest.identified(id));

  @override
  void dispose() {
    super.dispose();
    _formState.dispose();
  }

  Widget _buildCreateForm({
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
              hintText: 'Enter color groups name',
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
    // ref.easyListen(
    //   colorGroupsModifierProvider,
    //   whenData: (_) async {
    //     context.pop();
    //     ref.invalidate(getColorGroupsProvider);
    //     if (context.mounted) {
    //       openSnackEventSuccess(
    //         context,
    //         messageText: 'Completed successfully',
    //       );
    //     }
    //   },
    // );

    // преждевременный вызов colorGroupsDetails до открытия диалога
    ref.easyListen(colorGroupsDetailsLazyProvider);

    return DefinitionViewBuilder<NameRef>(
      title: const Text('Color Groups'),
      searchController: _formState.textController,
      itemCountListenable: (ref) {
        return ref
            .watch(
              getColorGroupsProvider((
                query: _formState.text,
                page: 0,
              )),
            )
            .whenData((data) => data.pagination.totalElements);
      },
      pageListenable: (ref, page) {
        return ref.watch(
          getColorGroupsProvider((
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
            onTap: () async {
              await ref
                  .read(colorGroupsDetailsLazyProvider.notifier)
                  .getGroupDetail(group.id);

              if (context.mounted) {
                openBlurredDialog(
                  context,
                  routeSettings: RouteSettings(name: _routeName),
                  child: _EditForm(
                    group: group,
                  ),
                );
              }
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
            title: "New Color Group",
            onConfirm: () => _onCreate(enteredValue),
            onDismiss: () => context.pop(),
            child: _buildCreateForm(
              onChanged: (value) => enteredValue = value,
            ),
          ),
        );
      },
    );
  }
}

class _EditForm extends ConsumerStatefulWidget {
  const _EditForm({required this.group});

  final NameRef group;

  @override
  ConsumerState<_EditForm> createState() => __EditFormState();
}

class __EditFormState extends ConsumerState<_EditForm> {
  final TextFormController _formState = TextFormController();
  String? _enteredName;

  @override
  void initState() {
    super.initState();
    _enteredName = widget.group.name;

    _formState.textController.text = ref
        .read(colorGroupsDetailsLazyProvider)
        .requireValue!
        .content
        .map((e) => e.color.name)
        .join(', ');

    _formState.delayedRequestFocus(context);
  }

  // void _onConfirm() {
  //   if (_formState.validate()) {
  //     notifier.create(
  //       ColorRequest.hexCode(
  //         name: _enteredName!,
  //         hexCode: _formState.textController.text,
  //       ),
  //     );
  //   }
  // }

  // void _onDelete() {
  //   if (isEditing) {
  //     notifier.delete(
  //       ColorRequest.identified(widget.colorEntity!.id),
  //     );
  //   } else {
  //     context.pop();
  //   }
  // }

  @override
  void dispose() {
    super.dispose();
    _formState.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(appliedColorFiltersProvider, (prev, next) {});

    return EntryDialog.edit(
      title: "Edit Color Group",
      onConfirm: () {},
      onDismiss: () {},
      child: Form(
        key: _formState.formKey,
        child: Column(
          children: [
            _buildNameField(),

            Padding(
              padding: const EdgeInsets.fromLTRB(20, 6, 20, 8),
              child: LabeledField(
                label: 'Color picker',
                child: Row(
                  spacing: 8,
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _formState.textController,
                        readOnly: true,
                        onTap: () async {
                          await showModalBottomSheet(
                            context: context,
                            isScrollControlled: true,
                            clipBehavior: Clip.antiAlias,
                            useSafeArea: true,
                            routeSettings: const RouteSettings(
                              name: 'ColorsSheetRoute',
                            ),
                            builder: (context) => const _ColorSelectionSheet(),
                          );
                        },
                        decoration: const InputDecoration(
                          hintText: 'Select color',
                          suffixIcon: Icon(Icons.arrow_drop_down_outlined),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Padding _buildNameField() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 6, 20, 8),
      child: LabeledField(
        label: 'Name',
        child: AutoTextField(
          initialValue: _enteredName,
          // focusNode: _formState.focusNode,
          decoration: const InputDecoration(
            hintText: 'Enter color name',
          ),
          validator: ValueValidator.combine([
            RequiredValidator.localized(context),
          ]),
          onChanged: (value) => _enteredName = value,
        ),
      ),
    );
  }
}

class _ColorSelectionSheet extends ConsumerWidget {
  const _ColorSelectionSheet();

  void _syncSelectedFilters(WidgetRef ref) {
    if (ref.read(appliedColorFiltersProvider).isEmpty) {
      final appliedFormServer = ref
          .read(colorGroupsDetailsLazyProvider)
          .requireValue!
          .content
          .map((e) => e.color.id)
          .toSet();

      ref
          .read(appliedColorFiltersProvider.notifier)
          .update((state) => state = appliedFormServer);
    }

    ref.read(appliedColorFiltersProvider.notifier).syncAppliedFilters();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(groupFilterOptionsProvider, (_, __) {});
    final scheme = Theme.of(context).colorScheme;

    return SearchableSheetBuilder(
      contentBuilder: (query) => PagedListBuilderListener<ColorEntity>(
        itemCountListenable: (ref) {
          return ref
              .watch(getColorsProvider((query: query, page: 0)))
              .whenData((data) => data.pagination.totalElements);
        },

        pageListenable: (ref, page) {
          return ref.watch(getColorsProvider((page: page, query: query)));
        },

        itemBuilder: (context, ref, color) {
          return CheckboxListTileListenable(
            text: color.name,
            listenable: (ref) => ref.watch(isSelectedColorsProvider(color.id)),
            onPressed: (value) {
              if (value != null) {
                ref
                    .read(groupFilterOptionsProvider.notifier)
                    .setValue(color.id, value);
              }
            },
          );
        },
        separatorBuilder: (_, __) => const Divider(height: 0),
        paginationLoading: () => SizedBox(
          height: 40,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: scheme.surface,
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
              child: CircularProgressIndicator.adaptive(),
            ),
          );
        },
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: FilledButton(
          onPressed: () {
            ref.read(appliedColorFiltersProvider.notifier).applied();
            context.pop();
          },
          child: const Text('Select'),
        ),
      ),
    );
  }
}
