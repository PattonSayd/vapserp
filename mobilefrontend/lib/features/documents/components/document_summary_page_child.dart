import 'package:flutter/material.dart';
import 'package:vaps_erp/core/mixins/discount_mixin.dart';
import 'package:vaps_erp/core/mixins/tax_mixin.dart';
import 'package:vaps_erp/features/documents/models/form_state_base.dart';
import 'package:vaps_erp/features/sale_management/documents/sale_waybill/presentation/sale_waybill_form_screen.dart';

class DocumentSummaryView extends StatelessWidget {
  const DocumentSummaryView({super.key, required this.forms});

  final List<FormStateBase> forms;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme scheme = theme.colorScheme;
    final bodyMedium = theme.textTheme.bodyMedium?.copyWith(
      fontWeight: FontWeight.w600,
    );

    final subtotal = forms.fold<num>(
      0,
      (sum, item) => sum + (item.subTotal),
    );

    final netAmount = forms.fold<num>(
      0,
      (sum, item) => sum + (item.netAmount),
    );

    num? discountAmount;
    num? vatAmount;

    if (forms.any((e) => e is DiscountMixin)) {
      final discount = forms.whereType<DiscountMixin>();
      discountAmount = discount.fold<num>(
        0,
        (sum, item) => sum + item.discountAmount,
      );
    }

    if (forms.any((e) => e is TaxMixin)) {
      final tax = forms.whereType<TaxMixin>();
      vatAmount = tax.fold<num>(
        0,
        (sum, item) => sum + item.totalTaxAmount,
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          const SizedBox(height: 16),
          const Text('The document is ready to be saved.'),
          const SizedBox(height: 16),
          DecoratedBox(
            decoration: BoxDecoration(
              color: scheme.surfaceBright,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(12),
              ),
            ),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Subtotal',
                        style: TextStyle(
                          fontSize: 16,
                        ),
                      ),
                      CurrencySymbolText(
                        subtotal,
                        builder: (context, text, currency) => Text(
                          '$text ${currency.symbol}',
                          style: bodyMedium,
                        ),
                      ),
                    ],
                  ),
                ),
                Divider(
                  height: 0,
                  color: scheme.outline,
                  indent: 16,
                  endIndent: 16,
                ),
                if (discountAmount != null)
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Discount amount',
                          style: TextStyle(
                            fontSize: 16,
                          ),
                        ),
                        CurrencySymbolText(
                          discountAmount,
                          builder: (context, text, currency) => Text(
                            '$text ${currency.symbol}',
                            style: bodyMedium,
                          ),
                        ),
                      ],
                    ),
                  ),
                Divider(
                  height: 0,
                  color: scheme.outline,
                  indent: 16,
                  endIndent: 16,
                ),
                if (vatAmount != null)
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Vat amount',
                          style: TextStyle(
                            fontSize: 16,
                          ),
                        ),
                        CurrencySymbolText(
                          vatAmount,
                          builder: (context, text, currency) => Text(
                            '$text ${currency.symbol}',
                            style: bodyMedium,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
          Divider(
            height: 0,
            color: scheme.outline,
            indent: 16,
            endIndent: 16,
          ),
          Container(
            decoration: BoxDecoration(
              color: scheme.inverseSurface,
              borderRadius: const BorderRadius.vertical(
                bottom: Radius.circular(12),
              ),
            ),
            padding: const EdgeInsets.symmetric(
              vertical: 10,
              horizontal: 12,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Total Amount',
                  style: TextStyle(
                    color: scheme.onInverseSurface,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                CurrencySymbolText(
                  netAmount,
                  builder: (context, text, currency) => Text(
                    '$text ${currency.symbol}',
                    style: bodyMedium?.copyWith(
                      color: scheme.onInverseSurface,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
