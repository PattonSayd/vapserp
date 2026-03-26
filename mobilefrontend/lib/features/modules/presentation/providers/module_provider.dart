import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaps_erp/core/extensions/auto_dispose_ref_extension.dart';
import 'package:vaps_erp/features/modules/data/module_repository.dart';
import 'package:vaps_erp/features/modules/domain/module.dart';
part 'module_provider.g.dart';

@riverpod
class ModuleNotifier extends _$ModuleNotifier {
  @override
  FutureOr<List<Module>> build() async => _loadData();

  FutureOr<List<Module>> _loadData() async {
    final repo = ref.watch(moduleRepositoryProvider);
    final CancelToken cancelToken = ref.cancelToken();
    return repo.getModules(cancelToken: cancelToken);
  }
}
