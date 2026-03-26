import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_library/ui_library.dart';
import 'package:vaps_erp/core/extensions/widget_ref_extension.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/features/definition_cards/main_groups/main_groups_picker_field.dart';
import 'package:vaps_erp/features/definition_cards/subgroups/subgroup_cards_dto.dart';
import 'package:vaps_erp/features/definition_cards/subgroups/subgroups_provider.dart';
import 'package:vaps_erp/features/sale_management/documents/sale_waybill/presentation/sale_waybill_main_screen.dart';
import 'package:vaps_erp/features/products/presentation/main_groups/product_main_groups_filter_chip.dart';
import 'package:vaps_erp/features/shared/builders/searchable_paged_builder.dart';
import 'package:vaps_erp/features/shared/paged_sliver_list_listener.dart';
import 'package:vaps_erp/features/shared/popups/entry_popup.dart';
import 'package:vaps_erp/features/shared/show_snack_event.dart';

@RoutePage()
class SubgroupCardsScreen extends ConsumerStatefulWidget {
  const SubgroupCardsScreen(this.title, {super.key});

  final String title;

  @override
  ConsumerState<SubgroupCardsScreen> createState() =>
      _SubgroupCardsScreenState();
}

class _SubgroupCardsScreenState extends ConsumerState<SubgroupCardsScreen> {
  final _mainGroupsFilters = ValueNotifier<Set<String>>({});
  static final String _routeName = 'SubgroupPopupRoute';

  @override
  void dispose() {
    _mainGroupsFilters.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ref.easyListen(
      subgroupsMutationProvider,
      whenData: (_) async {
        if (context.mounted) {
          openSnackEventSuccess(
            context,
            messageText: 'Completed successfully',
          );
        }
      },
    );
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final notifier = ref.read(subgroupsMutationProvider.notifier);

    return Unfocus(
      child: Scaffold(
        body: ValueListenableBuilder(
          valueListenable: _mainGroupsFilters,
          builder: (context, value, child) {
            final ids = value.join(',');
            return SearchablePagedBuilder(
              title: widget.title,
              filters: [
                ProductMainGroupsFilterChip(_mainGroupsFilters),
              ],
              onRefresh: (q) async {
                final _ = await ref.refresh(
                  subgroupsProvider(q, filters: ids).future,
                );
                HapticFeedback.mediumImpact();
              },
              onPaginate: (query) => ref
                  .read(subgroupsProvider(query, filters: ids).notifier)
                  .paginate(),
              contentBuilder: (query) => SliverSafeArea(
                top: false,
                sliver: PagedSliverBuilderListener<SubgroupCards>(
                  listener: (ref) =>
                      ref.watch(subgroupsProvider(query, filters: ids)),
                  itemBuilder: (_, item, index) {
                    return GestureDetector(
                      onTap: () async {
                        final result = await openBlurredDialog<SubgroupCards>(
                          context,
                          routeSettings: RouteSettings(
                            name: _routeName,
                          ),
                          child: _EntryPopupBuilder(
                            initialValue: item,
                            title: "Edit subgroup",
                            labelText: "Enter name",
                            onRemove: () {
                              context.pop();
                              notifier.delete(item.id, ids, query);
                            },
                          ),
                        );

                        if (result != null) {
                          notifier.patch(result, ids, query);
                        }
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 2),
                        child: SizedBox(
                          width: double.infinity,
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              color: scheme.surfaceBright,
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 8,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item.name,
                                    style: theme.textTheme.bodyLarge?.copyWith(
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  Text(
                                    item.stockMainGroup.name,
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      color: scheme.onSurfaceVariant,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            );
          },
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () async {
            final result = await openBlurredDialog<SubgroupCards>(
              context,
              routeSettings: RouteSettings(
                name: _routeName,
              ),
              child: const _EntryPopupBuilder(
                title: "Create subgroup",
                labelText: "Enter name",
              ),
            );

            if (result != null) {
              notifier.create(result);
            }
          },
          tooltip: 'Add subgroup',
          elevation: 2,
          icon: const Icon(Icons.add),
          label: const Text('Add'),
        ),
      ),
    );
  }
}

class _EntryPopupBuilder extends StatefulWidget {
  const _EntryPopupBuilder({
    this.initialValue,
    this.onRemove,
    required this.title,
    required this.labelText,
  });

  final SubgroupCards? initialValue;
  final VoidCallback? onRemove;
  final String title;
  final String labelText;

  @override
  State<_EntryPopupBuilder> createState() => _EntryPopupBuilderState();
}

class _EntryPopupBuilderState extends State<_EntryPopupBuilder> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late final TextEditingController _controller;
  late NameRef? _selectedMainGroup;

  bool get _isEditing => widget.initialValue != null;

  String get _text => _controller.text.trim();

  @override
  void initState() {
    _selectedMainGroup = widget.initialValue?.stockMainGroup;
    _controller = TextEditingController(text: widget.initialValue?.name);
    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return EntryPopup(
      title: widget.title,
      onConfirm: () {
        if (_formKey.currentState?.validate() ?? false) {
          final selectedSubgroup = SubgroupCards(
            id: widget.initialValue?.id ?? '',
            name: _text,
            stockMainGroup: _selectedMainGroup!,
          );

          if (_isEditing && widget.initialValue == selectedSubgroup) {
            context.pop();
          } else {
            context.pop(selectedSubgroup);
          }
        }
      },
      onRemove: widget.onRemove,
      child: Form(
        key: _formKey,
        child: SurfaceContainer(
          child: Column(
            children: [
              MainGroupsPickerField(
                initialValue: _selectedMainGroup,
                onChanged: (v) {
                  _selectedMainGroup = v;
                },
              ),
              AutoTextField(
                useClearAction: true,
                controller: _controller,
                decoration: InputDecoration(
                  labelText: widget.labelText,
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'This field is required';
                  }
                  return null;
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
