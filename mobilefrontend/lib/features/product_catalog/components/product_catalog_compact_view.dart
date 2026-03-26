import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/documents/models/form_state_base.dart';
import 'package:vaps_erp/features/modules/presentation/modules_screen.dart';
import 'package:vaps_erp/features/product_catalog/components/product_catalog_list_view.dart';
import 'package:vaps_erp/features/product_catalog/product_catalog_views.dart';
import 'package:vaps_erp/features/product_catalog/product_lines_provider.dart';
import 'package:vaps_erp/features/products/domain/entities/product.dart';

class ProductCatalogCompactView extends StatelessWidget {
  const ProductCatalogCompactView({
    super.key,
    required this.items,
    required this.initialForm,
    required this.onFormPushed,
  });

  final PaginatedData<Product> items;
  final AsyncOpenFormsCallback onFormPushed;
  final FormStateBaseGetter initialForm;

  @override
  Widget build(BuildContext context) {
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
  });

  final AsyncOpenFormsCallback onFormPushed;
  final ProductFormStateBase initialState;

  @override
  ConsumerState<_ProductCardComponent> createState() =>
      _ProductCardComponentState();
}

class _ProductCardComponentState extends ConsumerState<_ProductCardComponent> {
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

    _uiNotifier.addListener(_onUnitChanged);
    super.initState();
  }

  void _onUnitChanged() {
    _notifier.setQuantity(
      _uiNotifier.value,
      qty: _uiNotifier.value.qtyCount,
    );
  }

  ProductLinesController get _notifier =>
      ref.read(productLinesControllerProvider.notifier);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final radius = 16.0;
    final product = _uiNotifier.value.product;

    ref.listen(
      productLinesControllerProvider.select((state) => state[product.id]),
      (prev, next) {
        // для сброса контроллера при удалении истории
        if (next == null) {
          _uiNotifier.value = widget.initialState;
        }
      },
    );

    return GestureDetector(
      onTap: () async {
        final line = await widget.onFormPushed(false, _uiNotifier.value);
        if (line != null) {
          _uiNotifier.value = line;
        }
      },
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: cs.surfaceBright,
          borderRadius: BorderRadius.circular(radius),
        ),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Stack(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.network(
                          'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?w=640&q=80',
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
                            Text(
                              'Code: ${product.code}',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: cs.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          ProductBalanceAndPriceText(
                            notifier: _uiNotifier,
                          ),
                          const SizedBox(width: 8),
                          ProductAddedQtyText(
                            notifier: _uiNotifier,
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
