import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_library/ui_library.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/definition_cards/presentation/brands/brands_provider.dart';
import 'package:vaps_erp/features/definition_cards/presentation/categories/categories_provider.dart';
import 'package:vaps_erp/features/definition_cards/presentation/manufacturers/manufacturers_provider.dart';
import 'package:vaps_erp/features/definition_cards/shelves/shelf_dto.dart';
import 'package:vaps_erp/features/product_definitions/domain/product_groups_data.dart';
import 'package:vaps_erp/features/product_definitions/presentation/product_definition_screen.dart';
import 'package:vaps_erp/features/products/presentation/components/product_groups_sheet.dart';
import 'package:vaps_erp/features/shared/check_circle_indocator.dart';
import 'package:vaps_erp/features/shared/controllers/enum_editing_controller.dart';
import 'package:vaps_erp/features/shared/sliver_bar_imply.dart';
import 'package:vaps_erp/features/shared/paged_sliver_list_listener.dart';
import 'package:vaps_erp/features/shelves/presentation/providers/shelves_provider.dart';

@RoutePage()
class ProductGroupsDefScreen extends StatefulWidget {
  const ProductGroupsDefScreen({super.key, this.data});

  final ProductGroupsData? data;

  @override
  State<ProductGroupsDefScreen> createState() => _ProductGroupsDefScreenState();
}

class _ProductGroupsDefScreenState extends State<ProductGroupsDefScreen> {
  final FieldOptionController _mainGroupController = FieldOptionController();
  final FieldOptionController _subgroupController = FieldOptionController();
  final FieldOptionController _manufacturerController = FieldOptionController();
  final FieldOptionController _categoryController = FieldOptionController();
  final FieldOptionController _brandController = FieldOptionController();
  final FieldOptionController _shelfController = FieldOptionController();

  @override
  void initState() {
    super.initState();
    if (widget.data != null) {
      _mainGroupController.state = widget.data!.mainGroup;
      _subgroupController.state = widget.data!.subGroup;
      _manufacturerController.state = widget.data!.manufacturer;
      _categoryController.state = widget.data!.category;
      _brandController.state = widget.data!.brand;
      _shelfController.state = widget.data!.shelf;
    }
  }

  @override
  void dispose() {
    _mainGroupController.dispose();
    _subgroupController.dispose();
    _manufacturerController.dispose();
    _categoryController.dispose();
    _brandController.dispose();
    _shelfController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Unfocus(
      child: Scaffold(
        body: SafeArea(
          child: Center(
            child: CustomScrollView(
              slivers: [
                const SliverBarImply(
                  title: 'Group Definitions',
                ),
                SliverToBoxAdapter(
                  child: Center(
                    child: WindowsConstrainedLayout(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const SizedBox(height: 8),
                          // _buildMainGroupsFiled(),
                          ValueListenableBuilder(
                            valueListenable: _mainGroupController,
                            builder: (context, value, child) {
                              return _SubgroupsField(
                                controller: _subgroupController,
                                id: _mainGroupController.state?.id,
                              );
                            },
                          ),
                          _buildSubgroupsField(),
                          _buildCategoriesField(),
                          _buildBrandsField(),
                          _buildShelvesField(),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        bottomNavigationBar: BottomBarButton(
          text: const Text('Apply'),
          onPressed: () {
            context.pop<ProductGroupsData>(
              ProductGroupsData(
                mainGroup: _mainGroupController.state,
                subGroup: _subgroupController.state,
                manufacturer: _manufacturerController.state,
                category: _categoryController.state,
                brand: _brandController.state,
                shelf: _shelfController.state,
              ),
            );
          },
        ),
      ),
    );
  }

  ModalRadioPickerField<Shelf> _buildShelvesField() {
    return ModalRadioPickerField(
      _shelfController,
      labelText: 'Shelf',
      routeName: 'ShelvesSheet',
      itemCountListenable: (ref, query) {
        return ref
            .watch(
              getShelvesProvider((
                page: 0,
                query: query,
              )),
            )
            .whenData(
              (data) => data.pagination.totalElements,
            );
      },
      pageListenable: (ref, page, query) {
        return ref.watch(
          getShelvesProvider((
            page: page,
            query: query,
          )),
        );
      },
      itemBuilder: (context, ref, item) => ListTile(
        title: Text(item.name),
        trailing: CheckCircleIndicator(
          isSelected: _shelfController.text == item.name,
        ),
        onTap: () {
          context.pop(NameRef(id: item.id, name: item.name));
        },
      ),
    );
  }

  ModalRadioPickerField<NameRef> _buildBrandsField() => ModalRadioPickerField(
    _brandController,
    labelText: 'Brands',
    routeName: 'BrandsSheet',
    itemCountListenable: (ref, query) {
      return ref
          .watch(
            getBrandsProvider((
              page: 0,
              query: query,
            )),
          )
          .whenData(
            (data) => data.pagination.totalElements,
          );
    },
    pageListenable: (ref, page, query) {
      return ref.watch(
        getBrandsProvider((
          page: page,
          query: query,
        )),
      );
    },
    itemBuilder: (context, ref, item) => ListTile(
      title: Text(item.name),
      trailing: CheckCircleIndicator(
        isSelected: _brandController.text == item.name,
      ),
      onTap: () {
        context.pop(NameRef(id: item.id, name: item.name));
      },
    ),
  );

  ModalRadioPickerField<NameRef> _buildCategoriesField() =>
      ModalRadioPickerField(
        _categoryController,
        labelText: 'Category',
        routeName: 'CategoriesSheet',
        itemCountListenable: (ref, query) {
          return ref
              .watch(
                getCategoriesProvider((
                  page: 0,
                  query: query,
                )),
              )
              .whenData(
                (data) => data.pagination.totalElements,
              );
        },
        pageListenable: (ref, page, query) {
          return ref.watch(
            getCategoriesProvider((
              page: page,
              query: query,
            )),
          );
        },
        itemBuilder: (context, ref, item) => ListTile(
          title: Text(item.name),
          trailing: CheckCircleIndicator(
            isSelected: _categoryController.text == item.name,
          ),
          onTap: () {
            context.pop(NameRef(id: item.id, name: item.name));
          },
        ),
      );

  ModalRadioPickerField<NameRef> _buildSubgroupsField() =>
      ModalRadioPickerField(
        _manufacturerController,
        labelText: 'Manufacturer',
        routeName: 'ManufacturersSheet',
        itemCountListenable: (ref, query) {
          return ref
              .watch(
                getManufacturersProvider((
                  page: 0,
                  query: query,
                )),
              )
              .whenData(
                (data) => data.pagination.totalElements,
              );
        },
        pageListenable: (ref, page, query) {
          return ref.watch(
            getManufacturersProvider((
              page: page,
              query: query,
            )),
          );
        },
        itemBuilder: (context, ref, item) => ListTile(
          title: Text(item.name),
          trailing: CheckCircleIndicator(
            isSelected: _manufacturerController.text == item.name,
          ),
          onTap: () {
            context.pop(NameRef(id: item.id, name: item.name));
          },
        ),
      );

  // ModalRadioPickerField<NameRef> _buildMainGroupsFiled() =>
  //     ModalRadioPickerField(
  //       _mainGroupController,
  //       labelText: 'Main group',
  //       routeName: 'MainGroupsSheet',
  //       itemCountListenable: (ref, query) {
  //         return ref
  //             .watch(
  //               getMainGroupsProvider((
  //                 page: 0,
  //                 query: query,
  //               )),
  //             )
  //             .whenData(
  //               (data) => data.pagination.totalElements,
  //             );
  //       },
  //       pageListenable: (ref, page, query) {
  //         return ref.watch(
  //           getMainGroupsProvider((
  //             page: page,
  //             query: query,
  //           )),
  //         );
  //       },
  //       itemBuilder: (context, ref, group) {
  //         return ListTile(
  //           title: Text(group.name),
  //           trailing: CheckCircleIndicator(
  //             isSelected: _mainGroupController.text == group.name,
  //           ),
  //           onTap: () {
  //             context.pop(NameRef(id: group.id, name: group.name));
  //             // Reset the selected subgroup when the main group changes
  //             _subgroupController.reset();
  //           },
  //         );
  //       },
  //     );
}

class _SubgroupsField extends StatelessWidget {
  const _SubgroupsField({required this.controller, required this.id})
    : _isActive = id != null;

  final FieldOptionController controller;
  final String? id;
  final bool _isActive;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 2, 16, 8),
      child: LabeledField(
        label: 'Subgroups',
        child: GestureDetector(
          onTap: _isActive ? () => _openModal(context) : null,
          child: AutoTextField(
            controller: controller,
            ignorePointers: true,
            enabled: _isActive,
            decoration: InputDecoration(
              hintText: 'Select subgroup',
              suffixIcon: Icon(
                Icons.arrow_drop_down,
                color: _isActive
                    ? null
                    : theme.colorScheme.onSurface.withValues(alpha: 0.3),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _openModal(BuildContext context) {
    // openModalSelection<NameRef>(
    //   selectionDelay: const Duration(milliseconds: 300),
    //   context: context,
    //   onSelection: (value) => controller.state = value,
    //   isScrollControlled: true,
    //   routeName: 'SubgroupsSheet',
    //   builder: _buildModal,
    // );
  }

  // Widget _buildModal(BuildContext context) {
  //   final ThemeData theme = Theme.of(context);
  //   return SearchableSheetBuilder(
  //     contentBuilder: (query) => PagedListBuilderListener<NameRef>(
  //       itemCountListenable: (ref) {
  //         return ref
  //             .watch(
  //               getSubgroupsNewProvider(
  //                 QueryPageWithId(query: query, id: id),
  //               ),
  //             )
  //             .whenData(
  //               (data) => data.pagination.totalElements,
  //             );
  //       },
  //       pageListenable: (ref, page) {
  //         return ref.watch(
  //           getSubgroupsNewProvider(
  //             QueryPageWithId(page: page, query: query, id: id),
  //           ),
  //         );
  //       },
  //       itemBuilder: (context, ref, product) {
  //         return ListTile(
  //           title: Text(product.name),
  //           trailing: CheckCircleIndicator(
  //             isSelected: controller.text == product.name,
  //           ),
  //           onTap: () {
  //             context.pop(
  //               NameRef(id: product.id, name: product.name),
  //             );
  //           },
  //         );
  //       },
  //       separatorBuilder: (_, __) => const Divider(height: 0),
  //       paginationLoading: () => SizedBox(
  //         height: 40,
  //         child: DecoratedBox(
  //           decoration: BoxDecoration(
  //             color: theme.colorScheme.surface,
  //           ),
  //         ),
  //       ),
  //       error: (e, st) => SliverFillRemaining(
  //         child: Center(
  //           child: Text('Error: $e'),
  //         ),
  //       ),
  //       loading: () {
  //         return const SliverFillRemaining(
  //           child: Center(
  //             child: BlinkingLoading(),
  //           ),
  //         );
  //       },
  //     ),
  //   );
  // }
}

class ModalRadioPickerField<T> extends StatelessWidget {
  const ModalRadioPickerField(
    this.controller, {
    super.key,
    this.labelText,
    this.routeName,
    required this.itemCountListenable,
    required this.pageListenable,
    required this.itemBuilder,
    this.validator,
  });

  final OptionController controller;
  final String? labelText;
  final String? routeName;
  final AsyncValue<int> Function(WidgetRef ref, String query)
  itemCountListenable;
  final AsyncValue<PaginatedData<T>> Function(
    WidgetRef ref,
    int page,
    String query,
  )
  pageListenable;

  final Widget Function(BuildContext context, WidgetRef ref, T item)
  itemBuilder;

  final String? Function(String? value)? validator;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _openModal(context),
      child: AutoTextField(
        controller: controller,
        ignorePointers: true,
        decoration: InputDecoration(
          labelText: labelText,
          suffixIcon: const Icon(Icons.arrow_drop_down),
        ),
        validator: validator,
      ),
    );
  }

  void _openModal(BuildContext context) {
    openModalSelection<dynamic>(
      selectionDelay: const Duration(milliseconds: 300),
      context: context,
      onSelection: (value) => controller.state = value,
      isScrollControlled: true,
      routeName: routeName,
      builder: _buildModal,
    );
  }

  Widget _buildModal(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return SearchableSheetBuilder(
      contentBuilder: (query) => PagedListBuilderListener<T>(
        itemCountListenable: (ref) => itemCountListenable(ref, query),
        pageListenable: (ref, page) => pageListenable(ref, page, query),
        itemBuilder: itemBuilder,
        separatorBuilder: (_, __) => const Divider(height: 0),
        paginationLoading: () => SizedBox(
          height: 40,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: theme.colorScheme.surface,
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
      ),
    );
  }
}
