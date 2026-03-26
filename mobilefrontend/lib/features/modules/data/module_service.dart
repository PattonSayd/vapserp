import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/core/services/api/helper_models/handle_rest_response.dart';
import 'package:vaps_erp/core/services/api/rest_client.dart';
import 'package:vaps_erp/core/utils/type_cast.dart';
import 'package:vaps_erp/features/modules/data/module_dto.dart';

final moduleServiceProvider = Provider.autoDispose<ModuleService>(
  (ref) => ModuleService(ref.read(restClientProvider)),
  name: 'moduleServiceProvider',
);

class ModuleService {
  final RestClient _client;

  const ModuleService(this._client);
  static const String path = '/api/modules';

  Future<List<ModuleDto>> getModules({
    CancelToken? cancelToken,
  }) async {
    final RestResponse response = await _client.get<APIMap>(
      path,
      cancelToken: cancelToken,
    );

    return handleRestResponse(response, (Object? json) {
      final data = json as List<dynamic>;
      return data.map((e) => ModuleDto.fromJson(e)).toList();
    });
  }
}
