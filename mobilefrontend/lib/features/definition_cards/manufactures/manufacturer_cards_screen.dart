import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_library/ui_library.dart';
import 'package:vaps_erp/core/extensions/widget_ref_extension.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/features/definition_cards/manufactures/manufacturers_provider.dart';
import 'package:vaps_erp/features/shared/builders/entry_name_popup_builder.dart';
import 'package:vaps_erp/features/shared/builders/searchable_paged_builder.dart';
import 'package:vaps_erp/features/shared/paged_sliver_list_listener.dart';
import 'package:vaps_erp/features/shared/show_snack_event.dart';

@RoutePage()
class ManufacturerCardsScreen extends ConsumerWidget {
  const ManufacturerCardsScreen(this.title, {super.key});

  final String title;

  static final String _routeName = 'ManufacturerPopupRoute';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.easyListen(
      manufacturersMutationProvider,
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
    final notifier = ref.read(manufacturersMutationProvider.notifier);

    return Unfocus(
      child: Scaffold(
        body: SearchablePagedBuilder(
          title: title,
          onRefresh: (q) async {
            final _ = await ref.refresh(manufacturersProvider(q).future);
            HapticFeedback.mediumImpact();
          },
          onPaginate: (query) =>
              ref.read(manufacturersProvider(query).notifier).paginate(),
          contentBuilder: (query) => SliverSafeArea(
            top: false,
            sliver: PagedSliverBuilderListener<NameRef>(
              listener: (ref) => ref.watch(manufacturersProvider(query)),
              itemBuilder: (_, item, index) {
                return GestureDetector(
                  onTap: () async {
                    final name = await openBlurredDialog<String>(
                      context,
                      routeSettings: RouteSettings(
                        name: _routeName,
                      ),
                      child: EntryNamePopupBuilder(
                        initialValue: item.name,
                        title: "Edit manufacturer",
                        labelText: "Enter name",
                        onRemove: () {
                          context.pop();
                          notifier.delete(item.id, query);
                        },
                      ),
                    );

                    if (name != null) {
                      notifier.patch(item.id, name, query);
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
            final result = await openBlurredDialog<String>(
              context,
              routeSettings: RouteSettings(
                name: _routeName,
              ),
              child: const EntryNamePopupBuilder(
                title: "Create manufacturer",
                labelText: "Enter name",
              ),
            );

            if (result != null && result.isNotEmpty) {
              notifier.create(result);
            }
          },
          tooltip: 'Add manufacturer',
          elevation: 2,
          icon: const Icon(Icons.add),
          label: const Text('Add'),
        ),
      ),
    );
  }
}
