import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:vaps_erp/features/purchasing_management/documents/purchase_waybill/domain/purchase_waybill_vm.dart';
import 'package:vaps_erp/features/sale_management/documents/sale_waybill/presentation/sale_waybill_form_screen.dart';
import 'package:vaps_erp/features/sale_management/documents/sale_waybill/presentation/sale_waybill_main_screen.dart';
import 'package:vaps_erp/features/modules/presentation/modules_screen.dart';

@RoutePage()
class SaleReturnWaybillDocumentDetailsScreen extends StatelessWidget {
  const SaleReturnWaybillDocumentDetailsScreen(this.data, {super.key});

  final PurchaseWaybillHeaderDetailsVm data;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Details'),
        flexibleSpace: const AppBarBackgroud(),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(12),
        separatorBuilder: (context, index) => const SizedBox(height: 6),
        itemCount: data.details.length + 3,
        itemBuilder: (context, index) {
          if (index == 0) {
            return Padding(
              padding: const EdgeInsets.only(left: 8),
              child: Text(
                'Document header',
                style: theme.textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            );
          }
          if (index == 1) {
            return SurfaceContainer(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Document serial: ${data.documentSerial}',
                  ),
                  Text(
                    'Document number: ${data.documentNumber}',
                  ),
                  Text(
                    'Date: ${data.documentDate}',
                  ),
                  if (data.externalDocumentNumber != null)
                    Text(
                      'Extenral Doc.: ${data.externalDocumentNumber}',
                    ),
                  if (data.externalDocumentDate != null)
                    Text(
                      'External date : ${data.externalDocumentDate}',
                    ),
                  Text(
                    'Account: ${data.account.name}',
                  ),
                  if (data.branch != null)
                    Text(
                      'Branch: ${data.branch!.name}',
                    ),
                  if (data.allSameWarehouse)
                    Text(
                      'Warehouse: ${data.toWarehouse!.name}',
                    ),
                  DecimalText(
                    data.totalAmount,
                    builder: (conxtext, text) => Text(
                      'Total Amount: $text',
                    ),
                  ),
                  Text(
                    'Total Quantity: ${data.totalQuantity}',
                  ),
                ],
              ),
            );
          }
          if (index == 2) {
            return Padding(
              padding: const EdgeInsets.only(left: 8, top: 4),
              child: Text(
                'Document products',
                style: theme.textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            );
          }
          final detailIndex = index - 3;
          final details = data.details[detailIndex];
          return SurfaceContainer(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Product code: ${details.product.code}',
                ),
                Text(
                  'Product name: ${details.product.name}',
                ),
                DecimalText(
                  details.quantity,
                  builder: (context, text) => Text('Quantity: $text'),
                ),
                Text(
                  'Unit: ${details.stockUnit.name}',
                ),
                DecimalText(
                  details.unitPrice,
                  builder: (context, text) => Text(
                    'Unit price: $text ${details.currency.symbol}',
                  ),
                ),
                if (details.sizes.isNotEmpty)
                  Text(
                    'Sizes: ${details.sizes.map((e) => '${e.name} (${e.count} ${details.stockUnit.name})').join(', ')}',
                  ),
                if (details.colors.isNotEmpty)
                  Text(
                    'Colors: ${details.colors.map((e) => '${e.name} (${e.count} ${details.stockUnit.name})').join(', ')}',
                  ),
                if (details.serialNumbers.isNotEmpty)
                  Text(
                    'Serial numbers: ${details.sizes.map((e) => e.name).join(', ')}',
                  ),
                DecimalText(
                  details.subTotal,
                  builder: (context, text) =>
                      Text('Subtotal: $text ${details.currency.symbol}'),
                ),
                DecimalText(
                  details.discount,
                  builder: (context, text) =>
                      Text('Dicount: $text ${details.currency.symbol}'),
                ),
                DecimalText(
                  details.netAmount,
                  builder: (context, text) =>
                      Text('NetAmount: $text ${details.currency.symbol}'),
                ),
                if (!data.allSameWarehouse)
                  Text('Warehouse: ${data.toWarehouse?.name}'),
                if (details.responsibilityCenter != null)
                  Text(
                    'Responsibility center: ${details.responsibilityCenter!.name}',
                  ),
                if (details.project != null)
                  Text('Project: ${details.project!.name}'),
              ],
            ),
          );
        },
        shrinkWrap: true,
      ),
    );
  }
}
