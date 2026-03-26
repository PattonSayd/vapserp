import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_library/ui_library.dart';
import 'package:vaps_erp/app/router/app_router.gr.dart';
import 'package:vaps_erp/core/extensions/widget_ref_extension.dart';
import 'package:vaps_erp/features/sale_management/documents/received_order/domain/received_order_vm.dart';
import 'package:vaps_erp/features/sale_management/documents/received_order/presentation/provider/received_order_provider.dart';

import 'package:vaps_erp/features/shared/builders/searchable_paged_builder.dart';
import 'package:vaps_erp/features/shared/paged_sliver_list_listener.dart';

@RoutePage()
class ReceivedOrderDocumentsScreen extends ConsumerWidget {
  const ReceivedOrderDocumentsScreen(this.title, {super.key});

  final String title;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme scheme = theme.colorScheme;

    ref.easyListen(
      receivedOrderByIdProvider,
      whenData: (data) {
        if (data != null) {
          context.pushRoute(
            ReceivedOrderDocumentDetailsRoute(data: data),
          );
        }
      },
    );

    return Unfocus(
      child: Scaffold(
        body: SearchablePagedBuilder(
          title: title,
          onRefresh: (q) async {
            final _ = await ref.refresh(
              receivedOrderListProvider(q).future,
            );
            HapticFeedback.mediumImpact();
          },
          onPaginate: (q) =>
              ref.read(receivedOrderListProvider(q).notifier).paginate(),
          contentBuilder: (q) => SliverSafeArea(
            top: false,
            sliver: PagedSliverBuilderListener<ReceivedOrderListItemVm>(
              listener: (ref) => ref.watch(receivedOrderListProvider(q)),
              separatorBuilder: (_, __) => const SizedBox(height: 5),
              itemBuilder: (_, item, index) {
                return GestureDetector(
                  onTap: () => ref
                      .read(receivedOrderByIdProvider.notifier)
                      .getById(item.id),
                  child: DecoratedBox(
                    decoration: BoxDecoration(color: scheme.surfaceBright),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 8,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: <Widget>[
                              CircleAvatar(
                                radius: 14,
                                child: Text(
                                  'NO',
                                  style: theme.textTheme.bodySmall,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: <Widget>[
                                    Text(
                                      "Doc. serial: ${item.documentSerial}",
                                      style: theme.textTheme.bodyLarge,
                                    ),
                                    Text(
                                      item.account.name,
                                      style: theme.textTheme.bodySmall,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      "Date: ${item.documentDate}",
                                      style: theme.textTheme.bodySmall,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
        floatingActionButton: FloatingActionButton.extended(
          heroTag: '<create groups FloatingActionButton tag>',
          onPressed: () async {
            context.pushRoute(
              const ReceivedOrderMainRoute(),
            );
          },
          tooltip: 'Add',
          elevation: 2,
          icon: const Icon(Icons.add),
          label: const Text('Add'),
        ),
      ),
    );
  }
}
