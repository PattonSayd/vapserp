import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_library/ui_library.dart';
import 'package:vaps_erp/features/definition_cards/presentation/group_definition_view_builder.dart';
import 'package:vaps_erp/features/definition_cards/presentation/sizes/get_size_groups_provider.dart';
import 'package:vaps_erp/features/definition_cards/presentation/text_form_controller.dart';
import 'package:vaps_erp/features/products/domain/entities/product_group.dart';
import 'package:vaps_erp/features/shared/popups/entry_popup.dart';

@RoutePage()
class SizeGroupsDefinitionScreen extends StatefulWidget {
  const SizeGroupsDefinitionScreen({super.key});

  @override
  State<SizeGroupsDefinitionScreen> createState() =>
      _SizeGroupsDefinitionScreenState();
}

class _SizeGroupsDefinitionScreenState
    extends State<SizeGroupsDefinitionScreen> {
  final TextFormController _formState = TextFormController();

  @override
  void initState() {
    super.initState();
    _formState.delayedRequestFocus(context);
  }

  @override
  void dispose() {
    super.dispose();
    _formState.dispose();
  }

  static final String _routeName = 'SizeGroupsDefinitionRoute';

  @override
  Widget build(BuildContext context) {
    return SizedBox();
    // return DefinitionViewBuilder<ProductGroup>(
    //   title: const Text('Size Groups'),
    //   searchController: _formState.textController,
    //   itemCountListenable: (ref) {
    //     return ref
    //         .watch(
    //           getSizeGroupsProvider((
    //             query: _formState.text,
    //             page: 0,
    //           )),
    //         )
    //         .whenData((data) => data.pagination.totalElements);
    //   },
    //   pageListenable: (ref, page) {
    //     return ref.watch(
    //       getSizeGroupsProvider((
    //         page: page,
    //         query: _formState.text,
    //       )),
    //     );
    //   },
    //   itemBuilder: (context, ref, group) {
    //     return Card(
    //       clipBehavior: Clip.antiAlias,
    //       elevation: 0,
    //       margin: EdgeInsets.zero,
    //       child: ListTile(
    //         onTap: () {
    //           openBlurredDialog(
    //             context,
    //             routeSettings: RouteSettings(
    //               name: _routeName,
    //             ),
    //             child: EntryDialog.edit(
    //               title: "Edit Size Group",
    //               child: const SizedBox(),
    //               onConfirm: () {},
    //               onDismiss: () {},
    //             ),
    //           );
    //         },
    //         title: Text(group.name),
    //       ),
    //     );
    //   },
    //   onFabTap: () {
    //     openBlurredDialog(
    //       context,
    //       routeSettings: RouteSettings(name: _routeName),
    //       child: EntryDialog.create(
    //         title: "New Size Group",
    //         onConfirm: () {},
    //         onDismiss: () => context.pop(),
    //         child: const SizedBox(),
    //       ),
    //     );
    //   },
    // );
  }
}
