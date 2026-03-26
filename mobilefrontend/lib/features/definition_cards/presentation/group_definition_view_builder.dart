import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_library/ui_library.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/shared/paged_sliver_list_listener.dart';
import 'package:vaps_erp/features/shared/pinned_search_app_bar.dart';

@Deprecated('Use PagedViewBuilder instead')
class DefinitionViewBuilder<T> extends StatelessWidget {
  const DefinitionViewBuilder({
    required this.title,
    required this.itemCountListenable,
    required this.pageListenable,
    required this.itemBuilder,
    required this.onFabTap,
    required this.searchController,
    this.keyboardDismissBehavior,
    super.key,
  });

  final Widget title;

  final VoidCallback onFabTap;
  final TextEditingController searchController;
  final ScrollViewKeyboardDismissBehavior? keyboardDismissBehavior;

  final AsyncValue<int> Function(WidgetRef ref) itemCountListenable;
  final AsyncValue<PaginatedData<T>> Function(WidgetRef ref, int page)
  pageListenable;

  final Widget Function(BuildContext context, WidgetRef ref, T item)
  itemBuilder;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final EdgeInsets media = MediaQuery.viewPaddingOf(context);

    return Scaffold(
      body: Unfocus(
        child: CustomScrollView(
          keyboardDismissBehavior: keyboardDismissBehavior,
          slivers: [
            PinnedSearchAppBar(
              title: title,
              controller: searchController,
            ),
            SliverPadding(
              padding: EdgeInsets.fromLTRB(
                16.0,
                10.0,
                16.0,
                media.bottom,
              ),
              sliver: ListenableBuilder(
                listenable: searchController,
                builder: (context, child) {
                  return PagedListBuilderListener<T>(
                    itemCountListenable: itemCountListenable,
                    pageListenable: pageListenable,
                    itemBuilder: itemBuilder,
                    separatorBuilder: (_, __) => const SizedBox(
                      height: 8,
                    ),
                    paginationLoading: () => SizedBox(
                      height: 50,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: theme.cardTheme.color,
                        ),
                      ),
                    ),
                    error: (e, st) => SliverFillRemaining(
                      child: Center(
                        child: Text('Error: $e'),
                      ),
                    ),
                    loading: () {
                      return const SliverFillRemaining(
                        child: Center(
                          child: BlinkingLoading(),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        heroTag: '<create groups FloatingActionButton tag>',
        onPressed: onFabTap,
        child: const Icon(Icons.add),
      ),
    );
  }
}

// class PagedViewBuilder<T> extends StatelessWidget {
//   const PagedViewBuilder({
//     required this.title,
//     required this.itemCountListenable,
//     required this.pageListenable,
//     required this.itemBuilder,
//     required this.onFabTap,
//     required this.searchController,
//     this.keyboardDismissBehavior,
//     super.key,
//   });

//   final Widget title;

//   final VoidCallback onFabTap;
//   final TextEditingController searchController;
//   final ScrollViewKeyboardDismissBehavior? keyboardDismissBehavior;

//   final AsyncValue<int> Function(WidgetRef ref) itemCountListenable;
//   final AsyncValue<PaginatedData<T>> Function(WidgetRef ref, int page)
//   pageListenable;

//   final Widget Function(BuildContext context, WidgetRef ref, T item)
//   itemBuilder;

//   @override
//   Widget build(BuildContext context) {
//     final ThemeData theme = Theme.of(context);
//     final EdgeInsets media = MediaQuery.viewPaddingOf(context);

//     return Scaffold(
//       body: Unfocus(
//         child: CustomScrollView(
//           keyboardDismissBehavior: keyboardDismissBehavior,
//           slivers: [
//             PinnedSearchAppBar(
//               title: title,
//               controller: searchController,
//             ),
//             SliverPadding(
//               padding: EdgeInsets.fromLTRB(
//                 16.0,
//                 10.0,
//                 16.0,
//                 media.bottom,
//               ),
//               sliver: ListenableBuilder(
//                 listenable: searchController,
//                 builder: (context, child) {
//                   return PagedBuilderListener<T>(
//                     itemBuilder: itemBuilder,
//                     separatorBuilder: (_, __) => const SizedBox(
//                       height: 8,
//                     ),
//                   );
//                 },
//               ),
//             ),
//           ],
//         ),
//       ),
//       floatingActionButton: FloatingActionButton(
//         heroTag: '<create groups FloatingActionButton tag>',
//         onPressed: onFabTap,
//         child: const Icon(Icons.add),
//       ),
//     );
//   }
// }
