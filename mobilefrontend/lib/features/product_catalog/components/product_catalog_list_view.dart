import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_library/ui_library.dart';

import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/core/theme/extensions/module_icon_colors_extension.dart';
import 'package:vaps_erp/core/mixins/min_max_level_mixin.dart';
import 'package:vaps_erp/features/documents/components/quantity_text_field.dart';
import 'package:vaps_erp/features/documents/models/count_by_item.dart';
import 'package:vaps_erp/features/documents/models/form_state_base.dart';
import 'package:vaps_erp/features/sale_management/documents/sale_waybill/presentation/sale_waybill_form_screen.dart';
import 'package:vaps_erp/features/product_catalog/product_catalog_views.dart';
import 'package:vaps_erp/features/modules/presentation/modules_screen.dart';
import 'package:vaps_erp/features/product_catalog/components/product_catalog_grid_veiw.dart';
import 'package:vaps_erp/features/product_catalog/product_lines_provider.dart';
import 'package:vaps_erp/features/product_definitions/presentation/product_warehouses_def_screen.dart';
import 'package:vaps_erp/features/products/domain/entities/product.dart';
import 'package:vaps_erp/features/products/domain/entities/product_unit_card.dart';
import 'package:vaps_erp/features/shared/popups/popup_alert.dart';
import 'package:vaps_erp/features/warehouses/domain/warehouse.dart';

class ProductCatalogListView extends ConsumerWidget {
  const ProductCatalogListView({
    super.key,
    required this.items,
    required this.onFormPushed,
    required this.initialForm,
    this.policy,
  });

  final PaginatedData<Product> items;
  final AsyncOpenFormsCallback onFormPushed;
  final FormStateBaseGetter initialForm;
  final WarehousePolicy? policy;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      sliver: SliverList.separated(
        itemCount: items.content.length + (items.isLoadingMore ? 1 : 0),
        separatorBuilder: (context, index) => const SizedBox(height: 6),
        itemBuilder: (context, index) {
          if (index == items.content.length) {
            return const Padding(
              padding: EdgeInsets.all(16),
              child: Center(child: LoadingSpinner()),
            );
          }
          final item = items.content[index];
          return _ProductCardComponent(
            onFormPushed: onFormPushed,
            initialState: initialForm(item),
            policy: policy,
          );
        },
      ),
    );
  }
}

class _ProductCardComponent extends ConsumerStatefulWidget {
  const _ProductCardComponent({
    required this.onFormPushed,
    required this.initialState,
    this.policy,
  });

  final AsyncOpenFormsCallback onFormPushed;
  final ProductFormStateBase initialState;
  final WarehousePolicy? policy;

  @override
  ConsumerState<_ProductCardComponent> createState() =>
      _ProductCardComponentState();
}

class _ProductCardComponentState extends ConsumerState<_ProductCardComponent> {
  late final QuantityPolicyController _policyController;
  late final ValueNotifier<ProductFormStateBase> _uiNotifier;

  @override
  void initState() {
    /// инициализируем состояние из провайдера, если оно там есть,
    /// иначе используем начальное состояние из виджета
    /// это нужно для сохранения состояния при перестройках CatalogView
    final initState = widget.initialState;
    final providerState = ref.read(
      productLinesControllerProvider,
    )[initState.product.id];

    final state = providerState ?? initState;
    _uiNotifier = ValueNotifier<ProductFormStateBase>(state);

    _policyController = QuantityPolicyController(
      initialCount: state.qtyCount,
      balance: state.recalcBalanceOnUnitChange,
      policy:
          widget.policy ??
          state.warehouse.warehousePolicy.policyValue(
            state.product.canBelowZero,
          ),
      onShowWarning: _showPolicyWarn,
    );

    _policyController.addListener(_onCountChanged);
    _uiNotifier.addListener(_onUnitChanged);
    super.initState();
  }

  void _onCountChanged() {
    _notifier.setQuantity(
      _uiNotifier.value,
      qty: _policyController.count,
    );
  }

  void _onUnitChanged() {
    _policyController.syncBalanceAndCount(
      balance: _uiNotifier.value.recalcBalanceOnUnitChange,
      count: _uiNotifier.value.qtyCount,
    );
  }

  Future<void> _showPolicyWarn() async {
    await openBlurredDialog<void>(
      context,
      barrierDismissible: false,
      child: PopupAlert.warn(
        title: 'Quantity Exceeds Available Balance',
        text: Text(
          _policyController.policy.localize(context),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }

  ProductLinesController get _notifier =>
      ref.read(productLinesControllerProvider.notifier);

  void editTapped() async {
    final line = await widget.onFormPushed(
      _policyController.warnAccepted,
      _uiNotifier.value.copyWith(
        qtyCount: _policyController.count,
      ),
    );

    if (line != null) {
      _uiNotifier.value = line;
    }
  }

  @override
  void dispose() {
    _policyController.removeListener(_onCountChanged);
    _policyController.dispose();
    _uiNotifier.removeListener(_onUnitChanged);
    _uiNotifier.dispose();
    super.dispose();
  }

  bool _allowedMinMaxPopShown = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final radius = 16.0;
    final product = _uiNotifier.value.product;

    ref.listen<({num qty, dynamic line})>(
      productLinesControllerProvider.select(
        (state) {
          final line = state[product.id];
          final qty = line?.qtyCount ?? 0;
          return (qty: qty, line: line);
        },
      ),
      (prev, next) {
        final qty = next.qty;
        final currentLine = next.line;

        if (qty <= 0) {
          _allowedMinMaxPopShown = false;
          return;
        }

        if (_allowedMinMaxPopShown) return;

        if (currentLine is MaxLevelMixin) {
          final maxLimit = currentLine.maxAllowedLimit;
          final isMaxLevelEnabled = currentLine.isMaxLevelEnabled;

          if (isMaxLevelEnabled) {
            _allowedMinMaxPopShown = true;

            openBlurredDialog<void>(
              context,
              barrierDismissible: false,
              child: PopupAlert.warn(
                title: 'Policy',
                text: DecimalText(
                  maxLimit,
                  builder: (context, text) => Text(
                    'The maximum allowed quantity for this product is $text.',
                    style: theme.textTheme.bodyMedium,
                  ),
                ),
              ),
            );
          }
        }

        if (currentLine is MinLevelMixin) {
          final minLimit = currentLine.minAllowedLimit;
          final isMinLevelEnabled = currentLine.isMinLevelEnabled;

          if (isMinLevelEnabled && !_policyController.isOverBalance) {
            _allowedMinMaxPopShown = true;

            openBlurredDialog<void>(
              context,
              barrierDismissible: false,
              child: PopupAlert.warn(
                title: 'Policy',
                text: DecimalText(
                  minLimit,
                  builder: (context, text) => Text(
                    'The quantity exceeds the minimum allowed limit of $text.',
                    style: theme.textTheme.bodyMedium,
                  ),
                ),
              ),
            );
          }
        }
      },
    );

    ref.listen(
      productLinesControllerProvider.select((state) => state[product.id]),
      (prev, next) {
        // для сброса контроллера при удалении истории
        if (next == null) {
          _policyController.reset();
        }
      },
    );

    return SizedBox(
      height: 120,
      child: GestureDetector(
        onTap: () async {
          if (product.hasTracking) {
            editTapped();
          } else {
            await _policyController.increment();
          }
        },

        child: DecoratedBox(
          decoration: BoxDecoration(
            color: theme.cardColor,
            borderRadius: BorderRadius.circular(radius),
          ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
            child: Column(
              children: [
                Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.network(
                        'https://firebasestorage.googleapis.com/v0/b/deliverzler.appspot.com/o/public%2Fplaceholder.png?alt=media',
                        width: 64,
                        height: 40,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            product.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Code: ${product.code}',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.onSurface.withValues(
                                alpha: .6,
                              ),
                            ),
                          ),
                          ProductAddedQtyText(
                            notifier: _uiNotifier,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    ProductBalanceAndPriceText(
                      notifier: _uiNotifier,
                    ),
                  ],
                ),
                const Spacer(),
                SizedBox(
                  height: 38,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      if (product.hasTracking) ...[
                        if (product.isColorAndSizeTracking)
                          Consumer(
                            builder: (_, WidgetRef ref, __) {
                              final items = ref.watch(
                                productLinesControllerProvider.select(
                                  (state) => [
                                    ...?state[product.id]?.colors,
                                    ...?state[product.id]?.sizes,
                                  ],
                                ),
                              );

                              return ProductColorAndSizeTracking(
                                items: items,
                              );
                            },
                          )
                        else if (product.trackingBySize)
                          Consumer(
                            builder: (_, WidgetRef ref, __) {
                              final sizes = ref.watch(
                                productLinesControllerProvider.select(
                                  (state) => state[product.id]?.sizes,
                                ),
                              );
                              return ProductColorSizeTracking(
                                items: sizes ?? [],
                                icon: Icons.straighten,
                              );
                            },
                          )
                        else if (product.trackingByColor)
                          Consumer(
                            builder: (_, WidgetRef ref, __) {
                              final colors = ref.watch(
                                productLinesControllerProvider.select(
                                  (state) => state[product.id]?.colors,
                                ),
                              );
                              return ProductColorSizeTracking(
                                items: colors ?? [],
                                icon: Icons.color_lens_outlined,
                              );
                            },
                          )
                        else if (product.serialNumberTracking)
                          Consumer(
                            builder: (_, WidgetRef ref, __) {
                              final colors = ref.watch(
                                productLinesControllerProvider.select(
                                  (state) => state[product.id]?.colors,
                                ),
                              );
                              return ProductColorSizeTracking(
                                items: colors ?? [],
                                icon: Icons.qr_code_rounded,
                              );
                            },
                          )
                        else if (product.partialNumberTracking)
                          Consumer(
                            builder: (_, WidgetRef ref, __) {
                              final colors = ref.watch(
                                productLinesControllerProvider.select(
                                  (state) => state[product.id]?.colors,
                                ),
                              );
                              return ProductColorSizeTracking(
                                items: colors ?? [],
                                icon: Icons.confirmation_number_outlined,
                              );
                            },
                          ),
                      ] else
                        Expanded(
                          child: Consumer(
                            builder: (context, ref, child) {
                              final allowDecimal =
                                  _uiNotifier.value.allowDecimal;

                              return Row(
                                children: [
                                  AnimatedBuilder(
                                    animation: _policyController,
                                    builder: (context, _) {
                                      return StepperButton.filled(
                                        icon: Icons.remove,
                                        enabled: _policyController.canDecrement,
                                        onTap: () {
                                          _policyController.decrement();
                                        },
                                      );
                                    },
                                  ),
                                  SizedBox(
                                    width: 80,
                                    child: QuantityCountField.compact(
                                      key: ValueKey(
                                        'qty_field_${product.id}',
                                      ),
                                      controller: _policyController,
                                      allowDecimal: allowDecimal,
                                      onChange: (v) async =>
                                          await _policyController.setValue(v),
                                    ),
                                  ),
                                  AnimatedBuilder(
                                    animation: _policyController,
                                    builder: (context, _) {
                                      return StepperButton.filled(
                                        icon: Icons.add,
                                        enabled: _policyController.canIncrement,
                                        onTap: () async {
                                          await _policyController.increment();
                                        },
                                      );
                                    },
                                  ),
                                ],
                              );
                            },
                          ),
                        ),
                      if (!product.hasTracking)
                        DecoratedBox(
                          decoration: BoxDecoration(
                            color: theme.colorScheme.surface,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                            ),
                            child: ValueListenableBuilder(
                              valueListenable: _uiNotifier,
                              builder: (context, value, child) {
                                return ProductUnitDropDown(
                                  units: value.product.units,
                                  value: value.selectedUnit,
                                  onChanged: (newUnit) {
                                    if (value.selectedUnit == newUnit) return;
                                    _uiNotifier.value = _uiNotifier.value
                                        .copyWith(
                                          selectedUnit: newUnit,
                                          selectedPrice: newUnit!.unitPrice,
                                          qtyCount: 0,
                                        );
                                  },
                                );
                              },
                            ),
                          ),
                        ),
                      const SizedBox(width: 12),
                      EditIconButton(onTap: editTapped),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ProductUnitDropDown extends ConsumerWidget {
  const ProductUnitDropDown({
    super.key,
    required this.units,
    this.isExpanded = false,
    required this.onChanged,
    required this.value,
  });

  final List<ProductUnitCard> units;
  final ProductUnitCard value;
  final bool isExpanded;
  final ValueChanged<ProductUnitCard?> onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    return DropdownButtonHideUnderline(
      child: DropdownButton<ProductUnitCard>(
        value: value,
        isExpanded: isExpanded,
        items: units
            .map(
              (u) => DropdownMenuItem(
                value: u,
                child: Text(
                  u.unitCode,
                  maxLines: 1,
                  overflow: TextOverflow.fade,
                  softWrap: false,
                  style: theme.textTheme.bodyMedium,
                ),
              ),
            )
            .toList(),
        onChanged: onChanged,
        borderRadius: BorderRadius.circular(12),
        icon: const Icon(
          Icons.keyboard_arrow_down_rounded,
        ),
      ),
    );
  }
}

class ProductAddedQtyText extends ConsumerWidget {
  const ProductAddedQtyText({
    super.key,
    required this.notifier,
  });

  final ValueNotifier<ProductFormStateBase> notifier;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);

    return Row(
      children: [
        Icon(
          Icons.shopping_basket_outlined,
          size: 16,
          color: theme.extension<BrandColors>()!.green.darken(10),
        ),
        const SizedBox(width: 4),
        ValueListenableBuilder(
          valueListenable: notifier,
          builder: (context, value, child) {
            return DecimalText(
              value.divideAddedQtyByCoef,
              builder: (conxtext, text) {
                return Text(
                  text,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurface.withValues(alpha: .6),
                  ),
                );
              },
            );
          },
        ),
      ],
    );
  }
}

class EditIconButton extends StatelessWidget {
  const EditIconButton({
    super.key,
    this.onTap,
    this.dimension = 38,
  });
  final VoidCallback? onTap;
  final double? dimension;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Material(
      color: theme.colorScheme.surface,
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        onTap: onTap ?? () {},
        borderRadius: BorderRadius.circular(10),
        child: SizedBox.square(
          dimension: dimension ?? 38,
          child: const Icon(Icons.edit_outlined, size: 20),
        ),
      ),
    );
  }
}

class ProductBalanceAndPriceText extends ConsumerWidget {
  const ProductBalanceAndPriceText({super.key, required this.notifier});

  final ValueNotifier<ProductFormStateBase> notifier;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    return ValueListenableBuilder(
      valueListenable: notifier,
      builder: (context, value, child) {
        final unit = value.selectedUnit;
        final Color color = switch (unit.unitBalance) {
          < 0 => theme.colorScheme.error,
          _ => theme.colorScheme.onSurface,
        };

        return Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            DecimalText(
              unit.unitBalance,
              builder: (conxtext, text) {
                return Text(
                  '$text ${unit.unitCode}',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: color,
                    fontWeight: FontWeight.w700,
                  ),
                );
              },
            ),
            CurrencySymbolText(
              value.selectedPrice,
              builder: (context, text, currency) => Text(
                '$text ${currency.symbol}',
                style: theme.textTheme.bodyMedium,
              ),
            ),
          ],
        );
      },
    );
  }
}

class ProductColorAndSizeTracking extends StatelessWidget {
  const ProductColorAndSizeTracking({
    super.key,
    required this.items,
  });

  final List<CountByItem> items;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Expanded(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          const CircleAvatar(
            child: Padding(
              padding: EdgeInsets.all(6),
              child: Icon(
                Icons.color_lens_outlined,
                size: 20,
              ),
            ),
          ),
          const SizedBox(width: 2),
          const CircleAvatar(
            child: Padding(
              padding: EdgeInsets.all(6),
              child: Icon(
                Icons.straighten,
                size: 20,
              ),
            ),
          ),
          const SizedBox(width: 10),
          if (items.isNotEmpty)
            Flexible(
              child: StatusBadge(
                padding: const EdgeInsetsGeometry.symmetric(
                  vertical: 10,
                  horizontal: 8,
                ),
                child: Text(
                  '${items.first.name}/${items.last.name} - ${items.first.count}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurface,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class ProductColorSizeTracking extends StatelessWidget {
  const ProductColorSizeTracking({
    super.key,
    required this.items,
    required this.icon,
  });

  final List<CountByItem> items;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Expanded(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          CircleAvatar(
            child: Padding(
              padding: const EdgeInsets.all(6),
              child: Icon(
                icon,
                size: 20,
              ),
            ),
          ),
          const SizedBox(width: 10),
          if (items.isNotEmpty)
            Flexible(
              child: StatusBadge(
                padding: const EdgeInsetsGeometry.symmetric(
                  vertical: 10,
                  horizontal: 8,
                ),
                child: Text(
                  items.map((e) => '${e.name}-${e.count}').join(', '),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurface,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
