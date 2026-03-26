import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_library/ui_library.dart';
import 'package:vaps_erp/core/extensions/widget_ref_extension.dart';
import 'package:vaps_erp/features/definition_cards/shelves/selves_provider.dart';
import 'package:vaps_erp/features/definition_cards/shelves/shelf_dto.dart';
import 'package:vaps_erp/features/sale_management/documents/sale_waybill/presentation/sale_waybill_main_screen.dart';
import 'package:vaps_erp/features/shared/builders/entry_name_popup_builder.dart';
import 'package:vaps_erp/features/shared/builders/searchable_paged_builder.dart';
import 'package:vaps_erp/features/shared/paged_sliver_list_listener.dart';
import 'package:vaps_erp/features/shared/popups/entry_popup.dart';
import 'package:vaps_erp/features/shared/show_snack_event.dart';

@RoutePage()
class ShelfCardsScreen extends ConsumerWidget {
  const ShelfCardsScreen(this.title, {super.key});

  final String title;

  static final String _routeName = 'ShelfPopupRoute';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.easyListen(
      shelvesMutationProvider,
      whenData: (_) async {
        if (context.mounted) {
          openSnackEventSuccess(
            context,
            messageText: 'Completed successfully',
          );
        }
      },
    );

    final scheme = Theme.of(context).colorScheme;
    final notifier = ref.read(shelvesMutationProvider.notifier);

    return Unfocus(
      child: Scaffold(
        body: SearchablePagedBuilder(
          title: title,
          onRefresh: (q) async {
            final _ = await ref.refresh(shelvesProvider(q).future);
            HapticFeedback.mediumImpact();
          },
          onPaginate: (q) => ref.read(shelvesProvider(q).notifier).paginate(),
          contentBuilder: (q) => SliverSafeArea(
            top: false,
            sliver: PagedSliverBuilderListener<Shelf>(
              listener: (ref) => ref.watch(shelvesProvider(q)),
              itemBuilder: (_, item, index) {
                return GestureDetector(
                  onTap: () async {
                    final result = await openBlurredDialog<ShelfRequest>(
                      context,
                      routeSettings: RouteSettings(
                        name: _routeName,
                      ),
                      child: _EntryPopupBuilder(
                        initialValue: item,
                        title: "Edit shelf",
                        onRemove: () {
                          context.pop();
                          notifier.delete(item.id, q);
                        },
                      ),
                    );

                    if (result != null) {
                      notifier.patch(result, q);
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
                            vertical: 16,
                          ),
                          child: Text(
                            item.name,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () async {
            final result = await openBlurredDialog<ShelfRequest>(
              context,
              routeSettings: RouteSettings(
                name: _routeName,
              ),
              child: const _EntryPopupBuilder(
                title: "Create shelf",
              ),
            );

            if (result != null) {
              notifier.create(result);
            }
          },
          tooltip: 'Add shelf',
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
  });

  final Shelf? initialValue;
  final VoidCallback? onRemove;
  final String title;

  @override
  State<_EntryPopupBuilder> createState() => _EntryPopupBuilderState();
}

class _EntryPopupBuilderState extends State<_EntryPopupBuilder> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameCtrl;
  late final TextEditingController _descCtrl;

  bool get _isEditing => widget.initialValue != null;
  String get _text => _nameCtrl.text.trim();
  String get _desc => _descCtrl.text.trim();

  @override
  void initState() {
    _nameCtrl = TextEditingController(text: widget.initialValue?.name);
    _descCtrl = TextEditingController(text: widget.initialValue?.description);
    super.initState();
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return EntryPopup(
      title: widget.title,
      onConfirm: () {
        if (_formKey.currentState?.validate() ?? false) {
          if (_isEditing) {
            final newSelf = widget.initialValue!.copyWith(
              name: _text,
              description: _desc.isEmpty ? null : _desc,
            );

            if (widget.initialValue != newSelf) {
              final newData = ShelfRequest(
                id: newSelf.id,
                name: newSelf.name,
                description: _desc.isEmpty ? null : _desc,
              );
              context.pop(newData);
            }
          } else {
            final newData = ShelfRequest(
              name: _text,
              description: _desc.isEmpty ? null : _desc,
            );
            context.pop(newData);
          }
        }
      },
      onRemove: widget.onRemove,
      child: Form(
        key: _formKey,
        child: SurfaceContainer(
          child: Column(
            children: [
              AutoTextField(
                useClearAction: true,
                controller: _nameCtrl,
                decoration: const InputDecoration(
                  labelText: 'Enter name',
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'This field is required';
                  }
                  return null;
                },
              ),
              AutoTextField(
                useClearAction: true,
                controller: _descCtrl,
                decoration: const InputDecoration(
                  labelText: 'Enter description',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
