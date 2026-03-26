import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/definition_cards/data/services/product_groups_service.dart';
import 'package:vaps_erp/features/definition_cards/presentation/groups_common_provider.dart';
import 'package:vaps_erp/features/products/domain/entities/product_group.dart';

// final getSizeGroupsProvider = AsyncNotifierProvider.autoDispose
//     .family<GetGroups, PaginatedData<ProductGroup>, QueryPageArgs>(
//       (args) => GetGroups(args: args, path: StockGroupsService.mainGroup),
//       name: 'getSizeGroupsProvider',
//     );
