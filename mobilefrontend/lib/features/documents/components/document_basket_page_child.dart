import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:vaps_erp/core/mixins/discount_mixin.dart';
import 'package:vaps_erp/core/mixins/tax_mixin.dart';
import 'package:vaps_erp/features/documents/models/form_state_base.dart';
import 'package:vaps_erp/features/sale_management/documents/sale_waybill/presentation/sale_waybill_form_screen.dart';
import 'package:vaps_erp/features/stock_management/documents/product_transfer_slip/presentation/provider/product_transfer_slip_form_controller.dart';

class DocumentBasketView<T extends ProductFormStateBase>
    extends ConsumerWidget {
  const DocumentBasketView({
    super.key,
    required this.forms,
    required this.onAdd,
    required this.onTap,
    this.onRemove,
  });

  final List<T> forms;
  final VoidCallback onAdd;
  final void Function(T data, int index) onTap;
  final void Function(int index)? onRemove;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme scheme = theme.colorScheme;
    final bgColor = scheme.surfaceBright;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          const SizedBox(height: 16),
          DecoratedBox(
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(12),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Basket',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  IconButton.filled(
                    onPressed: onAdd,
                    icon: const Icon(Icons.add, size: 16, weight: 700),
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      textStyle: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                      backgroundColor: scheme.primary,
                      foregroundColor: scheme.onPrimary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 1),
          Expanded(
            child: ListView.separated(
              separatorBuilder: (context, index) => const SizedBox(height: 4),
              itemCount: forms.length + 1,
              itemBuilder: (context, index) {
                if (index == forms.length) {
                  final subtotal = forms.fold<num>(
                    0,
                    (sum, item) => sum + item.subTotal,
                  );

                  return Container(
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
                          'Subtotal',
                          style: TextStyle(
                            color: scheme.onInverseSurface,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        CurrencySymbolText(
                          subtotal,
                          builder: (context, text, currency) => Text(
                            '$text ${currency.symbol}',
                            style: TextStyle(
                              color: scheme.onInverseSurface,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }

                final state = forms[index];

                return Dismissible(
                  background: Container(
                    color: theme.colorScheme.errorContainer,
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20),
                    child: const Icon(Icons.delete),
                  ),
                  direction: DismissDirection.endToStart,
                  key: ValueKey(state.product.id),
                  onDismissed: (direction) {
                    if (onRemove != null) {
                      onRemove!.call(index);
                      HapticFeedback.mediumImpact();
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          duration: const Duration(milliseconds: 800),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 4,
                          ),
                          content: Row(
                            children: [
                              const Icon(
                                Icons.check_circle,
                                size: 18,
                                color: Colors.green,
                              ),
                              const SizedBox(width: 12),
                              Text('${state.product.name} removed'),
                            ],
                          ),
                        ),
                      );
                    }
                  },
                  child: GestureDetector(
                    onTap: () => onTap.call(state, index),
                    child: _CheckCard<T>(state: state),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _CheckCard<T extends ProductFormStateBase> extends StatelessWidget {
  const _CheckCard({required this.state});

  final T state;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final t = theme.textTheme;
    final textColor = theme.colorScheme.onSurface.withValues(alpha: 100);

    final num? discountAmount = state is DiscountMixin
        ? (state as DiscountMixin).discountAmount
        : null;

    final num? totalTaxAmount = state is TaxMixin
        ? (state as TaxMixin).totalTaxAmount
        : null;

    Widget moneyLine(String key, num value) => Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(key, style: t.labelMedium?.copyWith(color: textColor)),
        const SizedBox(width: 6),
        CurrencySymbolText(
          value,
          builder: (context, text, currency) => Text(
            '$text ${currency.symbol}',
            style: t.labelMedium?.copyWith(
              color: textColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );

    return ColoredBox(
      color: theme.colorScheme.surfaceBright,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Flexible(
                            child: Text(
                              state.product.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: t.titleSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          if (state is ProductTransferSlipFormState)
                            Text(
                              (state as ProductTransferSlipFormState)
                                  .movementType
                                  .localize(context),
                              style: t.titleSmall,
                            ),
                        ],
                      ),
                      const SizedBox(height: 2),
                      DefaultTextStyle(
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: t.bodySmall!.copyWith(color: textColor),
                        child: Row(
                          children: [
                            DecimalText(
                              state.qtyCount,
                              builder: (context, text) => Text(text),
                            ),
                            const SizedBox(width: 4),
                            const Text('×'),
                            const SizedBox(width: 4),
                            CurrencySymbolText(
                              state.selectedPrice,
                              builder: (context, text, currency) => Text(
                                '$text ${currency.symbol}',
                                style: t.bodySmall?.copyWith(color: textColor),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (discountAmount != null) ...[
                      moneyLine('Discount:', discountAmount),
                      const SizedBox(height: 4),
                    ],
                    if (totalTaxAmount != null)
                      moneyLine('Tax:', totalTaxAmount),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 8),
            const Divider(height: 1),
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Row(
                children: [
                  Text(
                    'NetAmount:',
                    style: t.labelLarge?.copyWith(color: textColor),
                  ),
                  const Spacer(),
                  CurrencySymbolText(
                    state.netAmount,
                    builder: (context, text, currency) => Text(
                      '$text ${currency.symbol}',
                      style: t.titleSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
