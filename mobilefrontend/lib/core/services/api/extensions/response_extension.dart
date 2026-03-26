import 'package:dio/dio.dart';
import 'package:vaps_erp/core/services/api/helper_models/handle_rest_response.dart';
import 'package:vaps_erp/core/services/api/helper_models/entity_converter.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';

extension ResponsePaginatedX on Response<Map<String, dynamic>> {
  PaginatedDataDto<T> toPaginated<T extends EntityConverter<dynamic>>(
    T Function(Map<String, dynamic>) fromJsonT,
  ) {
    return handleRestResponse(
      this,
      (json) =>
          PaginatedDataDto<T>.fromJson(json as Map<String, dynamic>, fromJsonT),
    );
  }
}
