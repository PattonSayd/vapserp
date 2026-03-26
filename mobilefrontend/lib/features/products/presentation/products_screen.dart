import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:vaps_erp/app/router/app_router.gr.dart';
import 'package:vaps_erp/features/shared/appbar/app_bar_background_painter.dart';
import 'package:vaps_erp/features/modules/presentation/modules_screen.dart';
import 'package:vaps_erp/features/products/presentation/brands/product_brands_filter_chip.dart';
import 'package:vaps_erp/features/products/presentation/categories/product_categories_filter_chip.dart';
import 'package:vaps_erp/features/products/presentation/manufacturers/product_manufacturers_filter_chip.dart';
import 'package:vaps_erp/features/products/presentation/main_groups/product_main_groups_filter_chip.dart';
import 'package:vaps_erp/features/products/presentation/products_provider.dart';
import 'package:vaps_erp/features/products/presentation/subgroups/product_sub_groups_filter_chip.dart';

@RoutePage()
class ProductsScreen extends ConsumerStatefulWidget {
  const ProductsScreen({super.key});

  @override
  ConsumerState<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends ConsumerState<ProductsScreen>
    with ProductsLogicMixin<ProductsScreen> {
  @override
  void paginateRequest(String query) {
    ref.read(productShortProvider(query, filter: filter).notifier).paginate();
  }

  Future<void> onRefresh() async {
    final _ = await ref.refresh(
      productShortProvider(query.value, filter: filter).future,
    );
    HapticFeedback.mediumImpact();
  }

  @override
  Widget build(BuildContext context) {
    final appbar = ProductFiltersBar(
      mainGroups: mainGroups,
      subgroups: subgroups,
      manufacturers: manufacturers,
      categories: categories,
      brands: brands,
      onChanged: onSearchTextChanged,
    );

    Widget bodyTiles = ListenableBuilder(
      listenable: Listenable.merge([
        query,
        mainGroups,
        subgroups,
        manufacturers,
        categories,
        brands,
      ]),
      builder: (context, child) {
        return _ProductListTile(
          query: query.value,
          filter: filter,
        );
      },
    );

    if (defaultTargetPlatform == TargetPlatform.iOS ||
        defaultTargetPlatform == TargetPlatform.macOS) {
      bodyTiles = CustomScrollView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        controller: scrollCtrl,
        slivers: [
          appbar,
          CupertinoSliverRefreshControl(
            onRefresh: onRefresh,
          ),
          bodyTiles,
        ],
      );
    } else {
      bodyTiles = RefreshIndicator(
        onRefresh: onRefresh,
        child: CustomScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          controller: scrollCtrl,
          slivers: [
            appbar,
            bodyTiles,
          ],
        ),
      );
    }

    return Scaffold(
      body: bodyTiles,
      floatingActionButton: ValueListenableBuilder<bool>(
        valueListenable: isVisible,
        builder: (context, isVisible, child) {
          return AnimatedSlide(
            duration: const Duration(milliseconds: 200),
            offset: isVisible ? Offset.zero : const Offset(0, 2),
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 200),
              opacity: isVisible ? 1 : 0,
              child: child,
            ),
          );
        },
        child: FloatingActionButton.extended(
          onPressed: () {
            context.pushRoute(const ProductDefinitionRoute());
          },
          tooltip: 'Add New Item',
          elevation: 2,
          icon: const Icon(Icons.add),
          label: const Text('Add Product'),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endContained,
    );
  }
}

class _ProductListTile extends ConsumerWidget {
  const _ProductListTile({
    required this.query,
    this.filter,
  });

  final String query;
  final ProductGroupFilters? filter;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme scheme = theme.colorScheme;
    final asyncProducts = ref.watch(
      productShortProvider(query, filter: filter),
    );

    return asyncProducts.when(
      data: (products) {
        return SliverPadding(
          padding: const EdgeInsets.only(bottom: 20),
          sliver: SliverList.separated(
            separatorBuilder: (_, __) => const SizedBox(height: 5),
            itemCount:
                products.content.length + (products.isLoadingMore ? 1 : 0),
            itemBuilder: (context, index) {
              if (index == products.content.length) {
                return const Padding(
                  padding: EdgeInsets.all(16),
                  child: Center(child: LoadingSpinner()),
                );
              }
              final product = products.content[index];
              return DecoratedBox(
                decoration: BoxDecoration(
                  color: scheme.surfaceBright,
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 16,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: <Widget>[
                                Text(
                                  product.name,
                                  style: theme.textTheme.bodySmall,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  "Code ${product.code}",
                                  style: theme.textTheme.bodyLarge,
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  "${index * 10} pcs",
                                  style: theme.textTheme.bodySmall,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 16),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.network(
                              'https://firebasestorage.googleapis.com/v0/b/deliverzler.appspot.com/o/public%2Fplaceholder.png?alt=media',
                              width: 60,
                              height: 60,
                              fit: BoxFit.cover,
                              cacheWidth: 120,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      },
      error: (e, st) => SliverFillRemaining(
        child: Center(
          child: Text('Error: $e'),
        ),
      ),
      loading: () {
        return const SliverFillRemaining(
          hasScrollBody: false,
          child: Center(child: LoadingSpinner()),
        );
      },
    );
  }
}

class ProductFiltersBar extends ConsumerWidget {
  const ProductFiltersBar({
    super.key,
    this.onChanged,
    required this.mainGroups,
    required this.subgroups,
    required this.manufacturers,
    required this.categories,
    required this.brands,
    this.actions,
  });

  final ValueSetter<String>? onChanged;
  final ValueNotifier<Set<String>> mainGroups;
  final ValueNotifier<Set<String>> subgroups;
  final ValueNotifier<Set<String>> manufacturers;
  final ValueNotifier<Set<String>> categories;
  final ValueNotifier<Set<String>> brands;
  final List<Widget>? actions;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ThemeData theme = Theme.of(context);
    return SliverAppBar(
      floating: true,
      pinned: false,
      actions: actions,
      titleSpacing: 10,
      title: SearchField(
        onChanged: onChanged,
        placeholder: 'Search products...',
      ),
      flexibleSpace: LayoutBuilder(
        builder: (context, constraints) {
          return CustomPaint(
            willChange: true,
            size: Size(constraints.maxWidth, 120),
            painter: const AppBarBackgroundPainter(),
          );
        },
      ),
      bottom: PreferredSize(
        preferredSize: const Size(double.infinity, kMinInteractiveDimension),
        child: ColoredBox(
          color: theme.brightness == Brightness.light
              ? theme.colorScheme.surface
              : Colors.transparent,
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            scrollDirection: Axis.horizontal,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ListenableBuilder(
                  listenable: Listenable.merge([
                    mainGroups,
                    subgroups,
                    manufacturers,
                    categories,
                    brands,
                  ]),
                  builder: (context, child) {
                    final selected =
                        mainGroups.value.isNotEmpty ||
                        subgroups.value.isNotEmpty ||
                        manufacturers.value.isNotEmpty ||
                        categories.value.isNotEmpty ||
                        brands.value.isNotEmpty;

                    if (!selected) {
                      return const SizedBox.shrink();
                    }
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: FilterChip(
                        clipBehavior: Clip.hardEdge,
                        selected: selected,
                        deleteIcon: const Icon(Icons.close),
                        onDeleted: selected
                            ? () {
                                mainGroups.value = <String>{};
                                subgroups.value = <String>{};
                                manufacturers.value = <String>{};
                                categories.value = <String>{};
                                brands.value = <String>{};
                              }
                            : null,
                        label: Text(
                          'Clear all',
                          style: TextStyle(
                            color: selected ? theme.colorScheme.primary : null,
                            fontWeight: selected
                                ? FontWeight.w500
                                : FontWeight.normal,
                          ),
                        ),
                        onSelected: (_) {},
                      ),
                    );
                  },
                ),
                ProductMainGroupsFilterChip(mainGroups),
                const SizedBox(width: 8),
                ValueListenableBuilder(
                  valueListenable: mainGroups,
                  builder: (context, value, child) {
                    return ProductSubgroupsFilterChip(
                      subgroups,
                      mainGroupId: value.join(','),
                      enable: value.isNotEmpty,
                    );
                  },
                ),
                const SizedBox(width: 8),
                ProductManufacturersFilterChip(manufacturers),
                const SizedBox(width: 8),
                ProductCategoriesFilterChip(categories),
                const SizedBox(width: 8),
                ProductBrandsFilterChip(brands),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class SearchField extends StatelessWidget {
  const SearchField({
    super.key,
    this.onTap,
    this.placeholder = 'Search...',
    this.controller,
    this.onChanged,
  });

  final VoidCallback? onTap;
  final String placeholder;
  final TextEditingController? controller;
  final ValueSetter<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return CupertinoTextField(
      controller: controller,
      onChanged: onChanged,
      clearButtonMode: OverlayVisibilityMode.editing,
      onTap: onTap,
      placeholder: placeholder,
      padding: const EdgeInsets.all(8),
      prefix: Padding(
        padding: const EdgeInsets.only(left: 8),
        child: Icon(
          Icons.search,
          size: 22,
          color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
        ),
      ),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceBright,
        borderRadius: BorderRadius.circular(20),
      ),
    );
  }
}

mixin ProductsLogicMixin<T extends StatefulWidget> on State<T> {
  late final ScrollController scrollCtrl;
  final isVisible = ValueNotifier<bool>(true);
  Timer? debounce;
  final query = ValueNotifier<String>('');

  void paginateRequest(String query);

  final mainGroups = ValueNotifier<Set<String>>({});
  final subgroups = ValueNotifier<Set<String>>({});
  final manufacturers = ValueNotifier<Set<String>>({});
  final categories = ValueNotifier<Set<String>>({});
  final brands = ValueNotifier<Set<String>>({});

  void showFab() {
    if (!isVisible.value) {
      isVisible.value = true;
    }
  }

  void hideFab() {
    if (isVisible.value) {
      isVisible.value = false;
    }
  }

  ProductGroupFilters get filter => ProductGroupFilters(
    mainGroupIds: mainGroups.value,
    subgroupIds: subgroups.value,
    manufacturerIds: manufacturers.value,
    categoryIds: categories.value,
    brandIds: brands.value,
  );

  bool get isBottom {
    if (!scrollCtrl.hasClients) return false;
    final double maxScroll = scrollCtrl.position.maxScrollExtent;
    final double currentScroll = scrollCtrl.offset;
    return currentScroll >= (maxScroll * 0.9);
  }

  void onScroll() {
    switch (scrollCtrl.position.userScrollDirection) {
      case ScrollDirection.idle:
        break;
      case ScrollDirection.forward:
        showFab();
        break;
      case ScrollDirection.reverse:
        hideFab();
        break;
    }

    if (isBottom) {
      paginateRequest(query.value);
    }
  }

  void onSearchTextChanged(String value) {
    debounce?.cancel();
    debounce = Timer(const Duration(milliseconds: 350), () {
      query.value = value.trim();
    });
  }

  @mustCallSuper
  @override
  void initState() {
    super.initState();
    mainGroups.addListener(() {
      if (mainGroups.value.isEmpty) {
        subgroups.value = <String>{};
      }
    });
    scrollCtrl = ScrollController();
    scrollCtrl.addListener(onScroll);
  }

  @mustCallSuper
  @override
  void dispose() {
    mainGroups.dispose();
    subgroups.dispose();
    manufacturers.dispose();
    categories.dispose();
    brands.dispose();
    debounce?.cancel();
    scrollCtrl.removeListener(onScroll);
    scrollCtrl.dispose();
    query.dispose();
    isVisible.dispose();
    super.dispose();
  }
}
