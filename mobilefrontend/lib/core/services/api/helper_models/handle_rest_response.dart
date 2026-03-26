import 'package:dio/dio.dart';
import 'package:vaps_erp/core/error_handling/app_exception.dart';
import 'package:vaps_erp/core/error_handling/domain_exception_type.dart';
import 'package:vaps_erp/core/services/api/helper_models/response_wrapper.dart';

import 'package:vaps_erp/core/utils/type_cast.dart';

T handleRestResponse<T>(
  Response<Map<String, dynamic>> response,
  T Function(Object? json) fromJsonT,
) {
  final responseWrapper = ResponseWrapper.fromJson(
    response.data as APIMap,
    fromJsonT,
  );

  if (!responseWrapper.success) {
    throw AppException.domainException(
      type: DomainExceptionType.fromCode(responseWrapper.error!.code!),
      message: responseWrapper.message,
    );
  }

  return responseWrapper.data as T;
}
