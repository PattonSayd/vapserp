import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/modules/presentation/modules_screen.dart';

@Deprecated(
  'Use PagedBuilderListener instead. This widget will be removed in future versions.',
)
class PagedListBuilderListener<T> extends ConsumerWidget {
  const PagedListBuilderListener({
    super.key,
    required this.itemCountListenable,
    required this.pageListenable,
    required this.itemBuilder,
    this.pageSize = 20,
    required this.separatorBuilder,
    this.paginationLoading,
    required this.loading,
    required this.error,
  });

  /// Retrieves the total number of items in the list
  final AsyncValue<int> Function(WidgetRef ref) itemCountListenable;

  /// Retrieves a specific page of data
  final AsyncValue<PaginatedData<T>> Function(WidgetRef ref, int page)
  pageListenable;

  /// Builds an individual item (receives `T item`)
  final Widget Function(BuildContext context, WidgetRef ref, T item)
  itemBuilder;

  /// Page size
  final int pageSize;

  /// Builder for the separator between items
  final Widget Function(BuildContext, int) separatorBuilder;

  /// Widget to display while loading the entire list
  final Widget Function() loading;

  /// Widget to display while loading a specific page (pagination)
  final Widget Function()? paginationLoading;

  /// Widget to display in case of an error
  final Widget Function(Object error, StackTrace stackTrace) error;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncLength = itemCountListenable(ref);

    return asyncLength.when(
      data: (length) {
        return SliverList.separated(
          itemCount: length,
          separatorBuilder: separatorBuilder,
          itemBuilder: (context, index) {
            final page = index ~/ pageSize;
            final indexInPage = index % pageSize;
            final asyncPage = pageListenable(ref, page);
            return asyncPage.whenOrNull(
              data: (data) {
                if (indexInPage >= data.content.length) {
                  return const SizedBox.shrink();
                }
                final item = data.content[indexInPage];
                return itemBuilder(context, ref, item);
              },
              loading: paginationLoading,
            );
          },
        );
      },
      loading: () => loading(),
      error: (Object error, StackTrace stackTrace) =>
          this.error(error, stackTrace),
    );
  }
}

class PagedBuilderListener<T> extends ConsumerWidget {
  const PagedBuilderListener({
    super.key,
    required this.listener,
    this.separatorBuilder,
    required this.itemBuilder,
  });

  final AsyncValue<PaginatedData<T>> Function(WidgetRef ref) listener;
  final Widget Function(BuildContext context, T item, int currentIndex)
  itemBuilder;
  final Widget Function(BuildContext, int)? separatorBuilder;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncPaged = listener(ref);
    return asyncPaged.when(
      data: (data) {
        final items = data.content;
        return ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          separatorBuilder:
              separatorBuilder ??
              (_, __) => const Divider(height: 0, indent: 16, endIndent: 16),
          itemCount: items.length + (data.isLoadingMore ? 1 : 0),
          itemBuilder: (context, index) {
            if (index == items.length) {
              return const Padding(
                padding: EdgeInsets.all(16),
                child: Center(child: LoadingSpinner()),
              );
            }
            final item = items[index];
            return itemBuilder(context, item, index);
          },
        );
      },
      error: (e, st) => Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            Center(
              child: Icon(
                Icons.error_outline_outlined,
                color: Theme.of(context).colorScheme.error,
                size: 48,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'Error: $e',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
      loading: () => const Padding(
        padding: EdgeInsets.all(16.0),
        child: Center(child: LoadingSpinner()),
      ),
    );
  }
}

class PagedSliverBuilderListener<T> extends ConsumerWidget {
  const PagedSliverBuilderListener({
    super.key,
    required this.listener,
    this.separatorBuilder,
    required this.itemBuilder,
  });

  final AsyncValue<PaginatedData<T>> Function(WidgetRef ref) listener;
  final Widget Function(BuildContext context, T item, int index) itemBuilder;
  final Widget Function(BuildContext, int)? separatorBuilder;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncPaged = listener(ref);

    return asyncPaged.when(
      skipLoadingOnReload: true,
      data: (data) {
        final items = data.content;
        if (items.isEmpty && !data.isLoadingMore) {
          return const SliverFillRemaining(
            hasScrollBody: false,
            child: _EmptySliverComponent(),
          );
        }
        final totalItemCount = items.length + (data.isLoadingMore ? 1 : 0);

        return SliverList(
          delegate: SliverChildBuilderDelegate(
            (context, index) {
              if (index == items.length) {
                return const Padding(
                  padding: EdgeInsets.all(16),
                  child: Center(child: LoadingSpinner()),
                );
              }

              final item = items[index];

              if (separatorBuilder == null || index == items.length - 1) {
                return itemBuilder(context, item, index);
              }

              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  itemBuilder(context, item, index),
                  separatorBuilder!(
                    context,
                    index,
                  ),
                ],
              );
            },
            childCount: totalItemCount,
          ),
        );
      },
      error: (e, st) => SliverToBoxAdapter(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            children: [
              Center(
                child: Icon(
                  Icons.error_outline_outlined,
                  color: Theme.of(context).colorScheme.error,
                  size: 48,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Error: $e',
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
      loading: () => const SliverFillRemaining(
        child: Center(child: LoadingSpinner()),
      ),
    );
  }
}

class _EmptySliverComponent extends StatefulWidget {
  const _EmptySliverComponent();

  @override
  State<_EmptySliverComponent> createState() => _EmptySliverComponentState();
}

class _EmptySliverComponentState extends State<_EmptySliverComponent>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 450),
  )..forward();

  late final Animation<double> _fade = CurvedAnimation(
    parent: _c,
    curve: Curves.easeOutCubic,
  );

  late final Animation<double> _scale = Tween<double>(
    begin: 0.98,
    end: 1.0,
  ).animate(CurvedAnimation(parent: _c, curve: Curves.easeOutCubic));

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return FadeTransition(
      opacity: _fade,
      child: ScaleTransition(
        scale: _scale,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Container(
                padding: const EdgeInsets.fromLTRB(22, 22, 22, 18),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(28),
                  border: Border.all(
                    color: cs.outlineVariant.withValues(alpha: .55),
                  ),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      cs.surfaceContainerLowest,
                      cs.surfaceContainerLow,
                    ],
                  ),
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 26,
                      offset: const Offset(0, 14),
                      color: cs.shadow.withValues(alpha: .10),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // soft icon circle
                    Container(
                      width: 78,
                      height: 78,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: cs.primary.withValues(alpha: .10),
                        border: Border.all(
                          color: cs.primary.withValues(alpha: .18),
                        ),
                      ),
                      child: Icon(
                        Icons.inbox_outlined,
                        size: 38,
                        color: cs.primary,
                      ),
                    ),

                    const SizedBox(height: 16),

                    Text(
                      'It’s empty here for now',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.2,
                      ),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      'When items appear, they’ll be shown in this list.',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        height: 1.35,
                        color: theme.textTheme.bodyMedium?.color?.withValues(
                          alpha: 0.78,
                        ),
                      ),
                    ),

                    const SizedBox(height: 14),

                    // hint chip
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: cs.surfaceContainerHighest.withValues(
                          alpha: .65,
                        ),
                        borderRadius: BorderRadius.circular(999),
                        border: Border.all(
                          color: cs.outlineVariant.withValues(alpha: .55),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.swipe_down_outlined,
                            size: 16,
                            color: cs.onSurface.withValues(alpha: .70),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Pull down to refresh',
                            style: theme.textTheme.labelLarge?.copyWith(
                              fontWeight: FontWeight.w600,
                              color: cs.onSurface.withValues(alpha: .76),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
