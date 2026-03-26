// import 'package:auto_route/auto_route.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:ui_library/ui_library.dart';
// import 'package:vaps_erp/core/extensions/widget_ref_extension.dart';
// import 'package:vaps_erp/core/utils/validation/required_validator.dart';
// import 'package:vaps_erp/core/utils/validation/value_validator.dart';
// import 'package:vaps_erp/features/definition_cards/presentation/group_definition_view_builder.dart';
// import 'package:vaps_erp/features/shared/popups/entry_popup.dart';
// import 'package:vaps_erp/features/shared/show_snack_event.dart';
// import 'package:vaps_erp/features/shelves/data/dtos/shelf_dto.dart';
// import 'package:vaps_erp/features/shelves/data/dtos/shelf_requiest.dart';
// import 'package:vaps_erp/features/shelves/presentation/providers/shelves_provider.dart';

// @RoutePage()
// class ShelvesDefinitionScreen extends ConsumerStatefulWidget {
//   const ShelvesDefinitionScreen({super.key});

//   @override
//   ConsumerState<ShelvesDefinitionScreen> createState() =>
//       _ShelvesDefinitionScreenState();
// }

// class _ShelvesDefinitionScreenState
//     extends ConsumerState<ShelvesDefinitionScreen> {
//   final TextEditingController _searchContorller = TextEditingController();

//   @override
//   void dispose() {
//     super.dispose();
//     _searchContorller.dispose();
//   }

//   static final String _routeName = 'ShelfDefinitionSheet';

//   @override
//   Widget build(BuildContext context) {
//     ref.easyListen(
//       getShelfByIdProvider,
//       whenData: (shelf) {
//         if (shelf != null) {
//           openBlurredDialog(
//             context,
//             routeSettings: RouteSettings(name: _routeName),
//             child: _DialogFormFields(
//               shelf: shelf,
//             ),
//           );
//         }
//       },
//     );

//     ref.easyListen(
//       shelfMutationsProvider,
//       whenData: (_) async {
//         context.pop();
//         if (context.mounted) {
//           openSnackEventSuccess(
//             context,
//             messageText: 'Completed successfully',
//           );
//         }
//       },
//     );

//     return DefinitionViewBuilder<ShelfDto>(
//       title: const Text('Shelves'),
//       keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
//       searchController: _searchContorller,
//       itemCountListenable: (ref) {
//         return ref
//             .watch(
//               getShelvesProvider((
//                 query: _searchContorller.text,
//                 page: 0,
//               )),
//             )
//             .whenData((data) => data.pagination.totalElements);
//       },
//       pageListenable: (ref, page) {
//         return ref.watch(
//           getShelvesProvider((
//             page: page,
//             query: _searchContorller.text,
//           )),
//         );
//       },
//       itemBuilder: (context, ref, shelf) {
//         return _buildCardListTile(shelf, context);
//       },
//       onFabTap: () {
//         openBlurredDialog(
//           context,
//           routeSettings: RouteSettings(name: _routeName),
//           child: const _DialogFormFields(),
//         );
//       },
//     );
//   }

//   Card _buildCardListTile(ShelfDto shelf, BuildContext context) {
//     final ThemeData theme = Theme.of(context);
//     return Card(
//       clipBehavior: Clip.antiAlias,
//       elevation: 0,
//       margin: EdgeInsets.zero,
//       child: ListTile(
//         title: Text(shelf.name),
//         onTap: () => ref.read(getShelfByIdProvider.notifier).getById(shelf.id),
//         subtitle: shelf.description != null ? Text(shelf.description!) : null,
//         trailing: shelf.auditable.deleted
//             ? Badge(
//                 backgroundColor: theme.colorScheme.error,
//               )
//             : null,
//       ),
//     );
//   }
// }

// class _DialogFormFields extends ConsumerStatefulWidget {
//   const _DialogFormFields({this.shelf});
//   final ShelfDto? shelf;

//   @override
//   ConsumerState<_DialogFormFields> createState() => _DialogFormFieldsState();
// }

// class _DialogFormFieldsState extends ConsumerState<_DialogFormFields> {
//   final TextEditingController _nameController = TextEditingController();
//   final TextEditingController _descriptionController = TextEditingController();
//   final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

//   late final bool isEdit = widget.shelf != null;

//   @override
//   void initState() {
//     super.initState();
//     _setFormValuesFromExisting();
//   }

//   void _setFormValuesFromExisting() {
//     if (isEdit) {
//       final ShelfDto shelf = widget.shelf!;
//       _nameController.text = shelf.name;
//       _descriptionController.text = shelf.description ?? '';
//     }
//   }

//   @override
//   void dispose() {
//     super.dispose();
//     _nameController.dispose();
//     _descriptionController.dispose();
//   }

//   void onCreate() {
//     if (_formKey.currentState!.validate()) {
//       final request = ShelfRequest(
//         name: _nameController.text.trim(),
//         description: _descriptionController.text.trim().isEmpty
//             ? null
//             : _descriptionController.text,
//       );

//       if (isEdit) return; // TODO patch

//       ref.read(shelfMutationsProvider.notifier).create(request);
//     }
//   }

//   void onDelete() {
//     ref.read(shelfMutationsProvider.notifier).delete(widget.shelf!.id);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return EntryDialog(
//       dialogType: !isEdit ? EntryDialogType.create : EntryDialogType.edit,
//       title: !isEdit ? "New Shelf" : "Edit Shelf",
//       onConfirm: () => !isEdit ? onCreate() : () {},
//       onDismiss: () => !isEdit ? context.pop() : onDelete(),
//       child: Form(
//         key: _formKey,
//         child: Column(
//           children: [
//             _NameField(controller: _nameController),
//             _DescriptionField(controller: _descriptionController),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class _NameField extends StatelessWidget {
//   const _NameField({
//     required this.controller,
//   });

//   final TextEditingController controller;

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.fromLTRB(20, 6, 20, 8),
//       child: LabeledField(
//         label: 'Name',
//         child: AutoTextField(
//           controller: controller,
//           useClearAction: true,
//           decoration: const InputDecoration(
//             hintText: 'Enter name',
//           ),
//           validator: ValueValidator.combine([
//             RequiredValidator.localized(context),
//           ]),
//         ),
//       ),
//     );
//   }
// }

// class _DescriptionField extends StatelessWidget {
//   const _DescriptionField({
//     required this.controller,
//   });

//   final TextEditingController controller;

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.fromLTRB(20, 6, 20, 8),
//       child: LabeledField(
//         label: 'Decription',
//         child: AutoTextField(
//           controller: controller,
//           useClearAction: true,
//           decoration: const InputDecoration(
//             hintText: 'Enter description',
//           ),
//         ),
//       ),
//     );
//   }
// }
