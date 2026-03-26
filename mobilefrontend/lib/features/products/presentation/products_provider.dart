import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:vaps_erp/core/extensions/auto_dispose_ref_extension.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/documents/responsibility_center/responsibility_center_provider.dart';
import 'package:vaps_erp/features/definition_cards/presentation/groups_common_provider.dart';
import 'package:vaps_erp/features/product_definitions/data/dtos/product_definitions_request.dart';
import 'package:vaps_erp/features/products/data/repos/products_repo.dart';
import 'package:vaps_erp/features/products/domain/entities/product.dart';
import 'package:vaps_erp/features/products/domain/entities/product_short.dart';
import 'package:vaps_erp/features/products/presentation/main_groups/main_group_filters_provider.dart';

part 'products_provider.g.dart';

@Deprecated('remove it later')
// TODO переименовать на ProductDefinitionMutation
@riverpod
class ProductDefinitionController extends _$ProductDefinitionController {
  @override
  FutureOr<void> build() {}

  Future<void> create(ProductDefinitionsRequest request) async {
    state = const AsyncValue.loading();
    final CancelToken cancelToken = ref.cancelToken();
    state = await AsyncValue.guard(() async {
      final ProductsRepo repo = ref.watch(productsRepoProvider);
      await repo.create(request, cancelToken: cancelToken);
      // ref.invalidate(getProductListProvider); ///!!! fixed
    });
  }
}

@Deprecated('Use ProductByIdNotifier instead')
final getProductWarehouseTransferByIdProvider =
    AsyncNotifierProvider.autoDispose<
      GetProductWarehouseTransferByIdNotifier,
      Product?
    >(
      GetProductWarehouseTransferByIdNotifier.new,
      name: 'getProductWarehouseTransferByIdProvider',
    );

@Deprecated('Use ProductByIdNotifier instead')
class GetProductWarehouseTransferByIdNotifier extends AsyncNotifier<Product?> {
  @override
  Future<Product>? build() => null;

  Future<void> getById(String id) async {
    state = const AsyncValue.loading();
    final repo = ref.watch(productsRepoProvider);
    state = await AsyncValue.guard(() async {
      return repo.getById(id);
    });
  }
}

class ProductGroupFilters {
  final Set<String>? mainGroupIds;
  final Set<String>? subgroupIds;
  final Set<String>? manufacturerIds;
  final Set<String>? categoryIds;
  final Set<String>? brandIds;

  const ProductGroupFilters({
    this.mainGroupIds,
    this.subgroupIds,
    this.manufacturerIds,
    this.categoryIds,
    this.brandIds,
  });

  String? get mainGroupsStr => mainGroupIds?.join(',');
  String? get subgroupsStr => subgroupIds?.join(',');
  String? get manufacturersStr => manufacturerIds?.join(',');
  String? get categoriesStr => categoryIds?.join(',');
  String? get brandsStr => brandIds?.join(',');

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is ProductGroupFilters &&
        setEquals(other.mainGroupIds, mainGroupIds) &&
        setEquals(other.subgroupIds, subgroupIds) &&
        setEquals(other.manufacturerIds, manufacturerIds) &&
        setEquals(other.categoryIds, categoryIds) &&
        setEquals(other.brandIds, brandIds);
  }

  @override
  int get hashCode {
    return mainGroupIds.hashCode ^
        subgroupIds.hashCode ^
        manufacturerIds.hashCode ^
        categoryIds.hashCode ^
        brandIds.hashCode;
  }
}

@riverpod
class ProductShortNotifier extends _$ProductShortNotifier
    with PagedNotifier<ProductShort> {
  @override
  FutureOr<PaginatedData<ProductShort>> build(
    String query, {
    ProductGroupFilters? filter,
  }) async {
    return loadData((query: query, page: 0));
  }

  @override
  FutureOr<PaginatedData<ProductShort>> loadData(QueryPageArgs args) async {
    final repo = ref.watch(productsRepoProvider);
    final CancelToken cancelToken = ref.cancelToken();
    return repo.getProductsShort(
      args,
      filters: filter,
      cancelToken: cancelToken,
    );
  }
}

@riverpod
class ProductsNotifier extends _$ProductsNotifier with PagedNotifier<Product> {
  @override
  FutureOr<PaginatedData<Product>> build(
    String query, {
    ProductGroupFilters? filter,
    ProductQueryParams? params,
  }) async {
    return loadData((query: query, page: 0));
  }

  @override
  FutureOr<PaginatedData<Product>> loadData(QueryPageArgs args) async {
    final repo = ref.watch(productsRepoProvider);
    final CancelToken cancelToken = ref.cancelToken();
    return repo.getProductsList(
      args,
      filters: filter,
      params: params,
      cancelToken: cancelToken,
    );
  }
}

@riverpod
class ProductByIdNotifier extends _$ProductByIdNotifier {
  @override
  FutureOr<Product?> build() => null;

  Future<void> getById(String id) async {
    state = const AsyncValue.loading();
    final repo = ref.watch(productsRepoProvider);
    state = await AsyncValue.guard(() async {
      return repo.getById(id);
    });
  }
}

class ProductQueryParams {
  final String? customerId;
  final List<String>? warehouseList;
  final MovementType? movementType;

  const ProductQueryParams({
    this.customerId,
    this.warehouseList,
    this.movementType,
  });

  Map<String, dynamic> toJson() {
    return {
      if (customerId != null) 'customerId': customerId,
      if (warehouseList != null) 'warehouseList': warehouseList!.join(','),
      if (movementType != null) 'movementType': movementType!.index,
    };
  }

  @override
  String toString() =>
      'ProductQueryParams(customerId: $customerId, warehouseList: $warehouseList, movementType: $movementType)';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is ProductQueryParams &&
        other.customerId == customerId &&
        listEquals(other.warehouseList, warehouseList) &&
        other.movementType == movementType;
  }

  @override
  int get hashCode =>
      customerId.hashCode ^ warehouseList.hashCode ^ movementType.hashCode;
}

enum MovementType {
  incoming,
  outgoing,
  off,
}
