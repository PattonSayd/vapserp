import 'package:flutter/material.dart';
import 'package:ui_library/ui_library.dart';
import 'package:vaps_erp/core/theme/tokens/app_size.dart';
import 'package:vaps_erp/core/utils/text/text_scale.dart';
import 'package:vaps_erp/features/shared/rounded_buttons.dart';
import 'package:vaps_erp/features/modules/mockup/mockup.dart';
import 'package:vaps_erp/features/modules/mockup/mockup_service.dart';

class ModulesAppSearch extends StatelessWidget {
  const ModulesAppSearch({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      child: InputDecorator(
        isEmpty: true,
        decoration: const InputDecoration(
          hintStyle: TextStyle(fontSize: 16, color: Colors.grey),
          hintText: 'Search Modules',
          isDense: true,
          contentPadding: EdgeInsets.symmetric(vertical: 0, horizontal: 10),
          prefixIcon: Icon(Icons.search),
        ),
      ),
    );
  }

  // Widget _suggestionsBuilder(
  //   BuildContext context,
  //   SearchBoxController controller,
  // ) {
  //   final scheme = Theme.of(context).colorScheme;
  //   final modulesMock = NavigationMockup.menuItems;
  //   final query = controller.text.toLowerCase().trim();

  //   if (query.isEmpty) {
  //     return Center(
  //       child: Column(
  //         mainAxisAlignment: MainAxisAlignment.center,
  //         children: [
  //           Icon(
  //             Icons.search,
  //             size: 64,
  //             color: scheme.onSurface.withValues(alpha: .5),
  //           ),
  //           const SizedBox(height: 16),
  //           Text(
  //             'Type to search modules',
  //             style: TextStyle(
  //               fontSize: 16,
  //               color: scheme.onSurface.withValues(alpha: .5),
  //             ),
  //           ),
  //         ],
  //       ),
  //     );
  //   }

  //   final filtered = MenuSearchService.searchLeafNodesWithPath(
  //     modulesMock,
  //     query,
  //   );

  //   if (filtered.isEmpty) {
  //     return Center(
  //       child: Column(
  //         mainAxisAlignment: MainAxisAlignment.center,
  //         children: [
  //           Icon(
  //             Icons.search_off,
  //             size: 64,
  //             color: scheme.onSurface.withValues(alpha: .5),
  //           ),
  //           const SizedBox(height: 16),
  //           Text(
  //             'No results for "$query"',
  //             style: TextStyle(
  //               fontSize: 16,
  //               color: scheme.onSurface.withValues(alpha: .5),
  //             ),
  //           ),
  //         ],
  //       ),
  //     );
  //   }

  //   return ListView.separated(
  //     padding: const EdgeInsets.all(16),
  //     itemCount: filtered.length,
  //     separatorBuilder: (_, __) => const Divider(
  //       thickness: 0.2,
  //       height: 1,
  //     ),
  //     itemBuilder: (context, index) {
  //       final module = filtered[index];
  //       return AnimatedContainer(
  //         duration: Duration(milliseconds: 100 + (index * 50)),
  //         child: ListTile(
  //           leading: Icon(
  //             Icons.search,
  //             color: Theme.of(context).colorScheme.onPrimaryContainer,
  //           ),
  //           title: Text(
  //             module.leafNode.displayName,
  //             style: const TextStyle(fontWeight: FontWeight.w500),
  //           ),
  //           subtitle: Text(module.parentBreadcrumb),
  //           trailing: const Icon(Icons.arrow_forward_sharp, size: 20),
  //         ),
  //       );
  //     },
  //   );
  // }
}
