import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:ui_library/ui_library.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/core/mixins/min_max_level_mixin.dart';
import 'package:vaps_erp/features/documents/components/quantity_text_field.dart';
import 'package:vaps_erp/features/documents/models/form_state_base.dart';
import 'package:vaps_erp/features/sale_management/documents/sale_waybill/presentation/sale_waybill_form_screen.dart';
import 'package:vaps_erp/features/modules/presentation/modules_screen.dart';
import 'package:vaps_erp/features/product_catalog/components/product_catalog_list_view.dart';
import 'package:vaps_erp/features/product_catalog/product_catalog_views.dart';
import 'package:vaps_erp/features/product_catalog/product_lines_provider.dart';
import 'package:vaps_erp/features/products/domain/entities/product.dart';
import 'package:vaps_erp/features/shared/popups/popup_alert.dart';
import 'package:vaps_erp/features/warehouses/domain/warehouse.dart';

class ProductCatalogGridView extends ConsumerWidget {
  const ProductCatalogGridView({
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
      sliver: SliverGrid.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 6,
          mainAxisSpacing: 6,
          childAspectRatio: 0.81,
        ),
        itemCount: items.content.length + (items.isLoadingMore ? 1 : 0),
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
    _uiNotifier.addListener(onUnitChanged);
    super.initState();
  }

  void _onCountChanged() {
    _notifier.setQuantity(
      _uiNotifier.value,
      qty: _policyController.count,
    );
  }

  void onUnitChanged() {
    _policyController.syncBalanceAndCount(
      balance: _uiNotifier.value.recalcBalanceOnUnitChange,
      count: _uiNotifier.value.qtyCount,
    );
  }

  ProductLinesController get _notifier =>
      ref.read(productLinesControllerProvider.notifier);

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
    _uiNotifier.removeListener(onUnitChanged);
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

    return GestureDetector(
      onTap: () async {
        if (product.hasTracking) {
          editTapped();
        } else {
          await _policyController.increment();
        }
      },
      child: Container(
        decoration: BoxDecoration(
          color: theme.cardColor,
          borderRadius: BorderRadius.circular(radius),
        ),
        clipBehavior: Clip.antiAlias,
        child: Padding(
          padding: const EdgeInsets.all(6.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(radius),
                child: Stack(
                  children: [
                    AspectRatio(
                      aspectRatio: 1.35,
                      child: Image.network(
                        'https://firebasestorage.googleapis.com/v0/b/deliverzler.appspot.com/o/public%2Fplaceholder.png?alt=media',
                        fit: BoxFit.cover,
                        loadingBuilder: (c, w, p) => p == null
                            ? w
                            : const Center(
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              ),
                      ),
                    ),
                    Positioned(
                      right: 8,
                      top: 8,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          DecoratedBox(
                            decoration: BoxDecoration(
                              color: theme.colorScheme.surface,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              child: ProductAddedQtyText(
                                notifier: _uiNotifier,
                              ),
                            ),
                          ),
                          const SizedBox(width: 4),
                          DecoratedBox(
                            decoration: BoxDecoration(
                              color: theme.colorScheme.surface,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              child: ProductBalanceAndPriceText(
                                notifier: _uiNotifier,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Positioned(
                      right: 10,
                      bottom: 10,
                      child: EditIconButton(onTap: editTapped),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          product.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Code: ${product.code}',
                          style: TextStyle(
                            fontSize: 12,
                            color: theme.colorScheme.onSurface.withValues(
                              alpha: .6,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const Spacer(),
              SizedBox(
                height: 34,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            color: theme.colorScheme.surface,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: SizedBox(
                            height: double.infinity,
                            child: AnimatedBuilder(
                              animation: _policyController,
                              builder: (context, child) {
                                return Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceAround,
                                  children: [
                                    StepperButton(
                                      icon: Icons.remove,
                                      enabled: _policyController.canDecrement,
                                      onTap: () {
                                        _policyController.decrement();
                                      },
                                    ),
                                    Flexible(
                                      child: FittedBox(
                                        fit: BoxFit.scaleDown,
                                        child: DecimalText(
                                          _policyController.count,
                                          builder: (conxtext, text) {
                                            return Text(
                                              text,
                                              maxLines: 1,
                                              style: theme.textTheme.bodyMedium!
                                                  .copyWith(
                                                    color:
                                                        _policyController
                                                            .isOverBalance
                                                        ? theme
                                                              .colorScheme
                                                              .error
                                                        : null,
                                                  ),
                                            );
                                          },
                                        ),
                                      ),
                                    ),
                                    StepperButton(
                                      icon: Icons.add,
                                      enabled: _policyController.canIncrement,
                                      onTap: () async {
                                        await _policyController.increment();
                                      },
                                    ),
                                  ],
                                );
                              },
                            ),
                          ),
                        ),
                      ),
                    const SizedBox(width: 3),
                    if (!product.hasTracking)
                      Expanded(
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            color: theme.colorScheme.surface,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 4),
                            child: Consumer(
                              builder: (context, ref, child) {
                                return Row(
                                  children: [
                                    Flexible(
                                      child: ValueListenableBuilder(
                                        valueListenable: _uiNotifier,
                                        builder: (context, value, child) {
                                          return ProductUnitDropDown(
                                            isExpanded: true,
                                            units: value.product.units,
                                            value: value.selectedUnit,
                                            onChanged: (newUnit) {
                                              if (value.selectedUnit ==
                                                  newUnit) {
                                                return;
                                              }
                                              _uiNotifier.value = _uiNotifier
                                                  .value
                                                  .copyWith(
                                                    selectedUnit: newUnit,
                                                    qtyCount: 0,
                                                  );
                                            },
                                          );
                                        },
                                      ),
                                    ),
                                  ],
                                );
                              },
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class StepperButton extends StatelessWidget {
  const StepperButton({
    super.key,
    required this.icon,
    this.enabled = true,
    required this.onTap,
  }) : isFilled = false;

  const StepperButton.filled({
    super.key,
    required this.icon,
    this.enabled = true,
    required this.onTap,
  }) : isFilled = true;

  final IconData icon;
  final bool enabled;
  final VoidCallback onTap;
  final bool isFilled;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;

    return switch (!isFilled) {
      true => GestureDetector(
        onTap: enabled ? onTap : null,
        child: Icon(
          icon,
          size: 22,
          color: enabled ? null : color.onSurface.withValues(alpha: 0.38),
        ),
      ),
      _ => IconButton.filled(
        isSelected: enabled,
        style: IconButton.styleFrom(
          minimumSize: const Size(16, 16),
          padding: EdgeInsets.zero,
        ),
        onPressed: enabled ? onTap : null,
        icon: Icon(icon, color: color.onPrimary),
      ),
    };
  }
}
