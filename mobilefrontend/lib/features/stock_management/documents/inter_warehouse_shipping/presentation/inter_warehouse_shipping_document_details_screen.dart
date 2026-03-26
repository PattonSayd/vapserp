import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:vaps_erp/features/sale_management/documents/sale_waybill/presentation/sale_waybill_form_screen.dart';
import 'package:vaps_erp/features/sale_management/documents/sale_waybill/presentation/sale_waybill_main_screen.dart';
import 'package:vaps_erp/features/modules/presentation/modules_screen.dart';
import 'package:vaps_erp/features/stock_management/documents/inter_warehouse_shipping/domain/inter_warehouse_shipping_vm.dart';

@RoutePage()
class InterWarehouseShippingDocumentDetailsScreen extends StatelessWidget {
  const InterWarehouseShippingDocumentDetailsScreen(this.data, {super.key});

  final InterWarehouseShippingHeaderDetailsVm data;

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
                'Document headings',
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
                    'Source Warehouse: ${data.fromWarehouse.name}',
                  ),
                  Text(
                    'Shipping Warehouse: ${data.shippingWarehouse.name}',
                  ),
                  Text(
                    'Target Warehouse: ${data.toWarehouse.name}',
                  ),

                  CurrencySymbolText(
                    data.totalAmount,
                    builder: (context, text, currency) => Text(
                      'Total Amount: $text ${currency.symbol}',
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
                CurrencySymbolText(
                  details.unitPrice,
                  builder: (context, text, currency) => Text(
                    'Unit price: $text ${currency.symbol}',
                  ),
                ),
                Text(
                  'Is delivered: ${details.isDelivered ? "Yes" : "No"}',
                ),
                if (details.sizes.isNotEmpty)
                  Text('Sizes: ${details.sizes.map((e) => e.name).join(', ')}'),
                if (details.colors.isNotEmpty)
                  Text(
                    'Colors: ${details.colors.map((e) => e.name).join(', ')}',
                  ),
                if (details.serialNumbers.isNotEmpty)
                  Text(
                    'Serial numbers: ${details.serialNumbers.map((e) => e.name).join(', ')}',
                  ),
                CurrencySymbolText(
                  details.subTotal,
                  builder: (context, text, currency) => Text(
                    'Subtotal: $text ${currency.symbol}',
                  ),
                ),
                CurrencySymbolText(
                  details.netAmount,
                  builder: (context, text, currency) => Text(
                    'NetAmount: $text ${currency.symbol}',
                  ),
                ),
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
