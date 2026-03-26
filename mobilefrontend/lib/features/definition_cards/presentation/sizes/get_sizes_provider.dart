import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/core/error_handling/app_exception.dart';
import 'package:vaps_erp/core/extensions/auto_dispose_ref_extension.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/definition_cards/data/repos/sizes_repo.dart';
import 'package:vaps_erp/features/definition_cards/presentation/groups_common_provider.dart';

final getSizesProvider = FutureProvider.autoDispose
    .family<PaginatedData<NameRef>, QueryPageArgs>(
      (ref, args) async {
        final repo = ref.watch(sizesRepoProvider);
        final cancelToken = ref.cancelToken();

        // Debouncing searches by delaying the request.
        // If the search was cancelled during this delay, the network request will
        // not be performed.
        if (args.query.isNotEmpty) {
          await Future<void>.delayed(const Duration(milliseconds: 300));
          if (cancelToken.isCancelled) throw const CancelException();
        }

        return repo.getSizes(args, cancelToken: cancelToken);
      },
      name: 'getSizesProvider',
    );
