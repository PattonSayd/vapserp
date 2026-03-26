import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_library/ui_library.dart';
import 'package:vaps_erp/app/router/app_router.gr.dart';
import 'package:vaps_erp/core/extensions/widget_ref_extension.dart';

import 'package:vaps_erp/features/sale_management/documents/sale_waybill/presentation/sale_waybill_form_screen.dart';
import 'package:vaps_erp/features/shared/builders/searchable_paged_builder.dart';
import 'package:vaps_erp/features/shared/paged_sliver_list_listener.dart';
import 'package:vaps_erp/features/stock_management/documents/inter_warehouse_transfer/domain/inter_warehouse_transfer_vm.dart';
import 'package:vaps_erp/features/stock_management/documents/inter_warehouse_transfer/presentation/provider/inter_warehouse_transfer_provider.dart';

@RoutePage()
class InterWarehouseTransferDocumentsScreen extends ConsumerWidget {
  const InterWarehouseTransferDocumentsScreen(this.title, {super.key});
  final String title;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme scheme = theme.colorScheme;

    ref.easyListen(
      interWarehouseTransferByIdProvider,
      whenData: (data) {
        if (data != null) {
          context.pushRoute(
            InterWarehouseTransferDocumentDetailsRoute(data: data),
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
              interWarehouseTransferListProvider(q).future,
            );
            HapticFeedback.mediumImpact();
          },
          onPaginate: (q) => ref
              .read(interWarehouseTransferListProvider(q).notifier)
              .paginate(),
          contentBuilder: (q) => SliverSafeArea(
            top: false,
            sliver:
                PagedSliverBuilderListener<InterWarehouseTransferListItemVm>(
                  listener: (ref) =>
                      ref.watch(interWarehouseTransferListProvider(q)),
                  separatorBuilder: (_, __) => const SizedBox(height: 5),
                  itemBuilder: (_, item, index) {
                    return GestureDetector(
                      onTap: () => ref
                          .read(interWarehouseTransferByIdProvider.notifier)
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
                                      item.documentNumber.toString(),
                                      style: theme.textTheme.bodySmall,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceEvenly,
                                      children: <Widget>[
                                        Text(
                                          "Doc. serial: ${item.documentSerial}",
                                          style: theme.textTheme.bodyLarge,
                                        ),
                                        DecimalText(
                                          item.totalAmount,
                                          builder: (conxtext, text) => Text(
                                            'Amount: $text',
                                            style: theme.textTheme.bodySmall,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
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
              const InterWarehouseTransferMainRoute(),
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
