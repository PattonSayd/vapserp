import 'package:flutter/material.dart';
import 'package:vaps_erp/features/sale_management/documents/sale_waybill/presentation/sale_waybill_form_screen.dart';

class BottomSummoryRowsContainer extends StatelessWidget {
  const BottomSummoryRowsContainer({
    super.key,
    required this.child,
    this.bottomButton,
  });
  final Widget child;
  final Widget? bottomButton;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: bottomButton == null ? theme.colorScheme.surfaceBright : null,
        border: Border(
          top: BorderSide(
            color: theme.dividerColor,
            width: 1,
          ),
        ),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          width: double.infinity,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Divider(
                height: 0,
                color: theme.colorScheme.surfaceContainerHigh,
              ),
              ColoredBox(
                color: theme.colorScheme.surfaceBright,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 4,
                  ),
                  child: child,
                ),
              ),
              Divider(height: 0, color: theme.colorScheme.surfaceBright),
              const SizedBox(height: 10),
              ?bottomButton,
            ],
          ),
        ),
      ),
    );
  }
}

class BottomSummeryRows extends StatelessWidget {
  const BottomSummeryRows({
    super.key,
    required this.netAmount,
    this.discountAmount,
    this.totalTaxAmount,
    required this.subtotal,
  });

  final num subtotal;
  final num? discountAmount;
  final num? totalTaxAmount;
  final num netAmount;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      children: [
        BottomSummaryRow(
          label: 'Subtotal',
          value: subtotal,
        ),
        if (discountAmount != null && discountAmount! > 0)
          BottomSummaryRow(
            label: 'Total Discount',
            value: discountAmount,
            isDeduction: true,
          ),

        if (totalTaxAmount != null && totalTaxAmount! > 0)
          BottomSummaryRow(
            label: 'Total Tax',
            value: totalTaxAmount,
          ),
        const Divider(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Net Amount',
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            CurrencySymbolText(
              netAmount,
              builder: (context, text, currency) => Text(
                '$text ${currency.symbol}',
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: theme.colorScheme.primary,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class BottomSummaryRow extends StatelessWidget {
  const BottomSummaryRow({
    super.key,
    required this.label,
    this.value,
    this.isDeduction = false,
  });

  final String label;
  final num? value;
  final bool isDeduction;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurface.withValues(alpha: .7),
          ),
        ),
        CurrencySymbolText(
          value!,
          builder: (context, text, currency) => Text(
            isDeduction
                ? '- $text ${currency.symbol}'
                : '$text ${currency.symbol}',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: isDeduction
                  ? theme.colorScheme.error
                  : theme.colorScheme.onSurface,
            ),
          ),
        ),
      ],
    );
  }
}
