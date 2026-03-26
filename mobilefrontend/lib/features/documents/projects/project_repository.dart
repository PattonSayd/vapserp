import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/features/documents/projects/project_service.dart';
import 'package:vaps_erp/features/definition_cards/presentation/groups_common_provider.dart';
import 'package:vaps_erp/features/products/data/dto/filters_request.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';

final projectRepositoryProvider = Provider.autoDispose<ProjectRepository>(
  (ref) => ProjectRepository(ref.watch(projectServiceProvider)),
  name: 'projectRepositoryProvider',
);

class ProjectRepository {
  final ProjectService _service;
  const ProjectRepository(this._service);

  Future<PaginatedData<NameRef>> getProjects(
    QueryPageArgs args, {
    CancelToken? cancelToken,
  }) async {
    final request = FiltersRequest.search(
      page: args.page,
      filters: [
        ?F.col('name').like(args.query),
      ],
    );

    final PaginatedDataDto<NameRefDto> response = await _service.getProjects(
      request,
      cancelToken: cancelToken,
    );

    return response.toEntity;
  }
}
