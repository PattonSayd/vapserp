import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/core/services/api/helper_models/id_request.dart';
import 'package:vaps_erp/features/definition_cards/presentation/groups_common_provider.dart';
import 'package:vaps_erp/features/product_definitions/data/dtos/product_definitions_request.dart';
import 'package:vaps_erp/features/products/data/dto/product_short_dto.dart';
import 'package:vaps_erp/features/products/data/dto/filters_request.dart';
import 'package:vaps_erp/features/products/data/dto/product_dto.dart';
import 'package:vaps_erp/features/products/data/services/products_service.dart';
import 'package:vaps_erp/features/products/domain/entities/product_short.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/products/domain/entities/product.dart';
import 'package:vaps_erp/features/products/presentation/products_provider.dart';

final productsRepoProvider = Provider.autoDispose<ProductsRepo>(
  (ref) => ProductsRepo(ref.watch(productsServiceProvider)),
  name: 'productsRepoProvider',
);

class ProductsRepo {
  final ProductsService _service;
  const ProductsRepo(this._service);

  @Deprecated('Use getProductsList instead')
  Future<PaginatedData<ProductShort>> getProducts(
    FiltersRequest request, {
    CancelToken? cancelToken,
  }) async {
    final PaginatedDataDto<ProductShortDto> products = await _service
        .getProductsShort(
          request,
          cancelToken: cancelToken,
        );
    return products.toEntity;
  }

  Future<PaginatedData<Product>> getProductsList(
    QueryPageArgs args, {
    ProductGroupFilters? filters,
    ProductQueryParams? params,
    CancelToken? cancelToken,
  }) async {
    final request = FiltersRequest.search(
      page: args.page,
      filters: [
        ?F.col('name', groupId: 'search').like(args.query),
        ?F.col('code', groupId: 'search').like(args.query),
        ?F.col('mainGroup.id').inOp(filters?.mainGroupsStr),
        ?F.col('subGroup.id').inOp(filters?.subgroupsStr),
        ?F.col('manufacturer.id').inOp(filters?.manufacturersStr),
        ?F.col('category.id').inOp(filters?.categoriesStr),
        ?F.col('brand.id').inOp(filters?.brandsStr),
      ],
    );

    final response = await _service.getProducts(
      request,
      params: params,
      cancelToken: cancelToken,
    );

    return response.toEntity;
  }

  Future<PaginatedData<ProductShort>> getProductsShort(
    QueryPageArgs args, {
    ProductGroupFilters? filters,
    CancelToken? cancelToken,
  }) async {
    final request = FiltersRequest.searchOr(
      page: args.page,
      filters: [
        ?F.col('name').like(args.query),
        ?F.col('code').like(args.query),
        ?F.col('mainGroup.id').inOp(filters?.mainGroupsStr),
        ?F.col('subGroup.id').inOp(filters?.subgroupsStr),
        ?F.col('manufacturer.id').inOp(filters?.manufacturersStr),
        ?F.col('category.id').inOp(filters?.categoriesStr),
        ?F.col('brand.id').inOp(filters?.brandsStr),
      ],
    );

    final response = await _service.getProductsShort(
      request,
      cancelToken: cancelToken,
    );

    return response.toEntity;
  }

  Future<Product> getById(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final ProductDto response = await _service.getById(
      IdRequest(id: id),
      cancelToken: cancelToken,
    );

    return response.toEntity;
  }

  Future<void> create(
    ProductDefinitionsRequest request, {
    CancelToken? cancelToken,
  }) async {
    await _service.create(request, cancelToken: cancelToken);
  }
}
