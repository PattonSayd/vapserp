import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/currencies/data/currency_service.dart';
import 'package:vaps_erp/features/currencies/data/dtos/currency_dto.dart';
import 'package:vaps_erp/features/currencies/doimain/currency.dart';
import 'package:vaps_erp/features/products/data/dto/filters_request.dart';

final currencyRepoProvider = Provider.autoDispose<CurrencyRepository>(
  (ref) => CurrencyRepository(
    ref.watch(currencyServiceProvider),
  ),
  name: 'currencyRepoProvider',
);

class CurrencyRepository {
  final CurrencyService _service;
  const CurrencyRepository(this._service);

  Future<PaginatedData<Currency>> getCurrencies(
    ({String query, int page}) args, {
    CancelToken? cancelToken,
  }) async {
    final request = FiltersRequest.search(
      page: args.page,
      filters: [
        ?F.col('name').like(args.query),
        ?F.col('code').like(args.query),
      ],
    );

    final PaginatedDataDto<CurrencyDto> response = await _service.getCurrencies(
      request,
      cancelToken: cancelToken,
    );

    return response.toEntity;
  }
}
