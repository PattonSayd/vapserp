import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/features/appearance/presentation/providers/theme_settings_provider.dart';
import 'package:vaps_erp/features/documents/customer/domain/customer.dart';
import 'package:vaps_erp/features/documents/models/form_state_base.dart';
import 'package:vaps_erp/features/sale_management/documents/sale_waybill/presentation/sale_waybill_form_screen.dart';
import 'package:vaps_erp/features/product_catalog/components/product_catalog_compact_view.dart';
import 'package:vaps_erp/features/product_catalog/components/product_catalog_grid_veiw.dart';
import 'package:vaps_erp/features/product_catalog/components/product_catalog_list_view.dart';
import 'package:vaps_erp/features/product_catalog/product_lines_provider.dart';
import 'package:vaps_erp/features/products/domain/entities/product.dart';
import 'package:vaps_erp/features/products/presentation/products_provider.dart';
import 'package:vaps_erp/features/products/presentation/products_screen.dart';
import 'package:vaps_erp/features/settings/data/settings.dart';
import 'package:vaps_erp/features/shared/show_snack_event.dart';
import 'package:vaps_erp/features/stock_management/documents/product_transfer_slip/presentation/provider/product_transfer_slip_form_controller.dart';
import 'package:vaps_erp/features/warehouses/domain/warehouse.dart';

enum ProductViewMode { grid, list, compact }

typedef AsyncOpenFormsCallback =
    Future<ProductFormStateBase?> Function(
      bool warnAccepted,
      ProductFormStateBase state,
    );

typedef FormStateBaseGetter = ProductFormStateBase Function(Product product);

class ProductCalatogViews extends ConsumerStatefulWidget {
  const ProductCalatogViews({
    super.key,
    required this.onFormPushed,
    required this.queryParams,
    required this.initialForm,
    this.policy,
    this.viewMode,
  });

  final AsyncOpenFormsCallback onFormPushed;
  final FormStateBaseGetter initialForm;
  final ({Customer? customer, Warehouse? warehouse}) queryParams;
  final WarehousePolicy? policy;
  final ProductViewMode? viewMode;

  @override
  ConsumerState<ProductCalatogViews> createState() =>
      _ProductCalatogViewsState();
}

class _ProductCalatogViewsState extends ConsumerState<ProductCalatogViews>
    with ProductsLogicMixin<ProductCalatogViews> {
  @override
  void paginateRequest(String query) {
    ref
        .read(productsProvider(query, filter: filter, params: params).notifier)
        .paginate();
  }

  void onChangedViewMode(ProductViewMode mode) {
    final view = switch (mode) {
      ProductViewMode.grid => ProductViewMode.list,
      ProductViewMode.list => ProductViewMode.compact,
      ProductViewMode.compact => ProductViewMode.grid,
    };
    ref.read(Settings.productViewModeProvider.notifier).set(view.index);
  }

  late final params = ProductQueryParams(
    customerId: widget.queryParams.customer?.id,
    warehouseList: [?widget.queryParams.warehouse?.id],
  );

  Future<void> onRefresh() async {
    final _ = await ref.refresh(
      productsProvider(
        query.value,
        params: params,
        filter: filter,
      ).future,
    );
    HapticFeedback.mediumImpact();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    // для храния стейта при поиске, фильтрации и изменения view
    ref.listen(productLinesControllerProvider, (_, __) {});
    final appbar = Builder(
      builder: (context) {
        return ProductFiltersBar(
          mainGroups: mainGroups,
          subgroups: subgroups,
          manufacturers: manufacturers,
          categories: categories,
          brands: brands,
          onChanged: onSearchTextChanged,
          actions: [
            if (widget.viewMode == null)
              Consumer(
                builder: (context, ref, _) {
                  final viewIndex = ref.watch(Settings.productViewModeProvider);
                  final mode = ProductViewMode.values[viewIndex];
                  final icon = switch (mode) {
                    ProductViewMode.grid => Icons.grid_view_rounded,
                    ProductViewMode.list => Icons.view_agenda_rounded,
                    ProductViewMode.compact => Icons.view_list_rounded,
                  };
                  return IconButton(
                    icon: Icon(icon),
                    onPressed: () => onChangedViewMode(mode),
                  );
                },
              ),
            IconButton(
              icon: const Icon(Icons.history),
              onPressed: () {
                Scaffold.of(context).openEndDrawer();
              },
            ),
          ],
        );
      },
    );

    Widget body = ListenableBuilder(
      listenable: Listenable.merge([
        query,
        mainGroups,
        subgroups,
        manufacturers,
        categories,
        brands,
      ]),
      builder: (context, child) {
        return _ProductListViews(
          params: params,
          query: query.value,
          filter: filter,
          onFormPushed: widget.onFormPushed,
          initialForm: widget.initialForm,
          policy: widget.policy,
          viewMode: widget.viewMode,
        );
      },
    );

    if (defaultTargetPlatform == TargetPlatform.iOS ||
        defaultTargetPlatform == TargetPlatform.macOS) {
      body = CustomScrollView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        physics: const AlwaysScrollableScrollPhysics(),
        controller: scrollCtrl,
        slivers: [
          appbar,
          CupertinoSliverRefreshControl(
            onRefresh: onRefresh,
          ),
          body,
        ],
      );
    } else {
      body = RefreshIndicator(
        onRefresh: onRefresh,
        child: CustomScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          physics: const AlwaysScrollableScrollPhysics(),
          controller: scrollCtrl,
          slivers: [
            appbar,
            body,
          ],
        ),
      );
    }

    return AnnotatedRegion(
      value: ref.watch(themeSettingsProvider).statusBarOverlayStyle(),
      child: Scaffold(
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () {
            final controller = ref.read(productLinesControllerProvider);
            final addedProducts = controller.values.toList();
            if (addedProducts.isEmpty) {
              openSnackBarSimple(
                context,
                title: 'Information',
                message: 'No products added',
              );
              return;
            }

            context.pop(addedProducts);
          },
          tooltip: 'Apply',
          elevation: 2,
          icon: const Icon(Icons.add),
          label: const Text('Apply'),
        ),
        endDrawer: Drawer(
          child: Scaffold(
            appBar: AppBar(
              backgroundColor: cs.surface,
              foregroundColor: cs.onSurface,
              title: Text('History', style: theme.textTheme.titleLarge),
              leading: IconButton(
                icon: const Icon(Icons.close),
                onPressed: () {
                  context.pop();
                },
              ),
              actions: [
                IconButton(
                  icon: const Icon(Icons.delete_rounded),
                  onPressed: () {
                    ref.read(productLinesControllerProvider.notifier).clear();
                  },
                ),
              ],
            ),
            body: Consumer(
              builder: (context, ref, _) {
                final items = ref
                    .watch(productLinesControllerProvider)
                    .values
                    .toList();
                return ListView.separated(
                  separatorBuilder: (_, __) => const SizedBox(height: 4),
                  itemCount: items.length,
                  itemBuilder: (_, index) {
                    final product = items[index];
                    return ListTile(
                      // onTap: () {
                      //   widget.onFormPushed(true, product).then((updated) {
                      //     if (updated != null) {
                      //       ref
                      //           .read(productLinesControllerProvider.notifier)
                      //           .updateFormByState(updated);
                      //     }
                      //   });
                      // },
                      dense: true,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 12,
                      ),
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.zero,
                      ),
                      title: Text(product.product.name),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Code: ${product.product.code}'),
                          Text('Unit: ${product.selectedUnit.unitCode}'),
                          Text('Qty: ${product.qtyCount}'),
                          CurrencySymbolText(
                            product.selectedPrice,
                            builder: (context, text, currency) {
                              return Text(
                                'Price: $text ${currency.symbol}',
                                style: theme.textTheme.bodySmall,
                              );
                            },
                          ),
                          if (product is ProductTransferSlipFormState)
                            Text(
                              'Movement type: ${product.movementType.localize(context)}',
                              style: theme.textTheme.bodySmall?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                        ],
                      ),

                      trailing: IconButton(
                        onPressed: () {
                          ref
                              .read(productLinesControllerProvider.notifier)
                              .remove(product.product);
                        },
                        icon: const Icon(
                          Icons.remove_circle_outlined,
                          size: 20,
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ),
        body: body,
      ),
    );
  }
}

class _ProductListViews extends ConsumerWidget {
  const _ProductListViews({
    required this.query,
    this.filter,
    this.params,
    required this.onFormPushed,
    required this.initialForm,
    this.policy,
    this.viewMode,
  });

  final String query;
  final ProductGroupFilters? filter;
  final ProductQueryParams? params;
  final AsyncOpenFormsCallback onFormPushed;
  final FormStateBaseGetter initialForm;
  final WarehousePolicy? policy;
  final ProductViewMode? viewMode;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncProduct = ref.watch(
      productsProvider(query, filter: filter, params: params),
    );
    return asyncProduct.when(
      data: (data) {
        if (data.content.isEmpty) {
          return const EmptyItemSliver();
        }
        return SliverSafeArea(
          top: false,
          sliver: Consumer(
            builder: (context, ref, _) {
              final viewIndex =
                  viewMode?.index ??
                  ref.watch(Settings.productViewModeProvider);
              final mode = ProductViewMode.values[viewIndex!];
              return switch (mode) {
                ProductViewMode.grid => ProductCatalogGridView(
                  items: data,
                  onFormPushed: onFormPushed,
                  initialForm: initialForm,
                  policy: policy,
                ),
                ProductViewMode.list => ProductCatalogListView(
                  items: data,
                  onFormPushed: onFormPushed,
                  initialForm: initialForm,
                  policy: policy,
                ),
                ProductViewMode.compact => ProductCatalogCompactView(
                  items: data,
                  onFormPushed: onFormPushed,
                  initialForm: initialForm,
                ),
              };
            },
          ),
        );
      },
      loading: () => SliverToBoxAdapter(
        child: Column(
          children: List.generate(
            7,
            (index) => const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Skeleton(
                width: double.infinity,
                height: 80,
                borderRadius: BorderRadius.all(Radius.circular(12)),
              ),
            ),
          ),
        ),
      ),
      error: (error, stack) => SliverToBoxAdapter(
        child: Center(child: Text('Error: $error')),
      ),
    );
  }
}

class EmptyItemSliver extends StatefulWidget {
  const EmptyItemSliver({super.key});

  @override
  State<EmptyItemSliver> createState() => _EmptyItemSliverState();
}

class _EmptyItemSliverState extends State<EmptyItemSliver> {
  bool _visible = false;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        setState(() => _visible = true);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 48.0),
        child: Center(
          child: AnimatedSlide(
            duration: const Duration(milliseconds: 350),
            curve: Curves.easeOut,
            offset: _visible ? Offset.zero : const Offset(0, 0.06),
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 350),
              curve: Curves.easeOut,
              opacity: _visible ? 1 : 0,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 360),
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: colorScheme.surfaceBright,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        blurRadius: 26,
                        offset: const Offset(0, 16),
                        color: colorScheme.onSurface.withValues(alpha: .06),
                      ),
                    ],
                    border: Border.all(
                      color: colorScheme.outline.withValues(alpha: .08),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox(
                          width: 80,
                          height: 80,

                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [
                                  colorScheme.primary.withValues(alpha: .18),
                                  colorScheme.primary.withValues(alpha: .04),
                                ],
                              ),
                              border: Border.all(
                                color: colorScheme.primary.withValues(
                                  alpha: .25,
                                ),
                              ),
                            ),
                            child: Icon(
                              Icons.shopping_bag_outlined,
                              size: 34,
                              color: colorScheme.primary,
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        Text(
                          'Products not found',
                          style: textTheme.titleMedium?.copyWith(
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Try changing filters or search query to see more items.',
                          style: textTheme.bodyMedium?.copyWith(
                            color: textTheme.bodyMedium?.color?.withValues(
                              alpha: .7,
                            ),
                            height: 1.4,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 20),
                        // Кнопка
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class Skeleton extends StatefulWidget {
  final double? width;
  final double? height;
  final BorderRadius borderRadius;
  final Color? color;

  final bool isLoading;
  final Widget? child;

  const Skeleton({
    super.key,
    this.width,
    this.height,
    this.color,
    this.borderRadius = const BorderRadius.all(Radius.circular(8)),
    this.isLoading = true,
    this.child,
  });

  const Skeleton.text({
    super.key,
    this.width,
    this.height = 14,
    this.color,
    this.borderRadius = const BorderRadius.all(Radius.circular(4)),
    this.isLoading = true,
    this.child,
  });

  const Skeleton.circle({
    super.key,
    double size = 40,
    this.color,
    this.isLoading = true,
    this.child,
  }) : width = size,
       height = size,
       borderRadius = const BorderRadius.all(Radius.circular(999));

  @override
  State<Skeleton> createState() => _SkeletonState();
}

class _SkeletonState extends State<Skeleton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    )..repeat(reverse: true);

    _animation = Tween<double>(begin: 0.4, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final Color effectiveColor =
        widget.color ?? theme.colorScheme.surfaceBright;

    if (!widget.isLoading) {
      if (widget.child != null) return widget.child!;
      return const SizedBox.shrink();
    }

    return FadeTransition(
      opacity: _animation,
      child: SizedBox(
        width: widget.width,
        height: widget.height,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: effectiveColor,
            borderRadius: widget.borderRadius,
          ),
        ),
      ),
    );
  }
}
