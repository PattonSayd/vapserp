import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/features/modules/data/module_service.dart';
import 'package:vaps_erp/features/modules/domain/module.dart';

final moduleRepositoryProvider = Provider.autoDispose<ModuleRepository>(
  (ref) => ModuleRepository(ref.watch(moduleServiceProvider)),
  name: 'moduleRepositoryProvider',
);

class ModuleRepository {
  final ModuleService _service;
  const ModuleRepository(this._service);

  Future<List<Module>> getModules({
    CancelToken? cancelToken,
  }) async {
    final response = await _service.getModules(
      cancelToken: cancelToken,
    );

    return response.map((e) => e.toEntity).toList();
  }
}
