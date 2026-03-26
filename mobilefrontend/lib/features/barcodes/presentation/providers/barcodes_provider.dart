import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaps_erp/core/error_handling/app_exception.dart';
import 'package:vaps_erp/core/extensions/auto_dispose_ref_extension.dart';
import 'package:vaps_erp/core/services/api/helper_models/paginated_data.dart';
import 'package:vaps_erp/features/barcodes/data/dtos/barcode_request.dart';
import 'package:vaps_erp/features/barcodes/data/repos/barcodes_repo.dart';
import 'package:vaps_erp/features/definition_cards/presentation/groups_common_provider.dart';

import '../../domain/barcode.dart';
part 'barcodes_provider.g.dart';

final getBarcodesProvider = AsyncNotifierProvider.autoDispose
    .family<GetBarcodesNotifier, PaginatedData<Barcode>, QueryPageArgs>(
      GetBarcodesNotifier.new,
      name: 'getBarcodesProvider',
    );

class GetBarcodesNotifier extends AsyncNotifier<PaginatedData<Barcode>> {
  GetBarcodesNotifier(this.arg);
  final QueryPageArgs arg;
  @override
  FutureOr<PaginatedData<Barcode>> build() async => _getBarcodes();

  FutureOr<PaginatedData<Barcode>> _getBarcodes() async {
    final repo = ref.watch(barcodesRepoProvider);
    final cancelToken = ref.cancelToken();

    // Debouncing searches by delaying the request.
    // If the search was cancelled during this delay, the network request will
    // not be performed.
    if (arg.query.isNotEmpty) {
      await Future<void>.delayed(const Duration(milliseconds: 400));
      if (cancelToken.isCancelled) throw const CancelException();
    }

    return repo.getBarcodes(arg, cancelToken: cancelToken);
  }
}

final getBarcodeByIdProvider =
    AsyncNotifierProvider.autoDispose<GetBarcodeByIdNotifier, Barcode?>(
      GetBarcodeByIdNotifier.new,
      name: 'getBarcodeByIdProvider',
    );

class GetBarcodeByIdNotifier extends AsyncNotifier<Barcode?> {
  @override
  Future<Barcode>? build() => null;

  Future<void> getById(String id) async {
    state = const AsyncValue.loading();
    final repo = ref.watch(barcodesRepoProvider);

    state = await AsyncValue.guard(() async {
      return repo.getById(id);
    });
  }
}

final barcodeEditProvider =
    AsyncNotifierProvider.autoDispose<BarcodeEditNotifier, void>(
      BarcodeEditNotifier.new,
      name: 'barcodeEditProvider',
    );

class BarcodeEditNotifier extends AsyncNotifier<void> {
  @override
  FutureOr<void> build() {}

  Future<void> create(BarcodeRequest request) async {
    state = const AsyncValue.loading();
    final repo = ref.watch(barcodesRepoProvider);
    state = await AsyncValue.guard(() async {
      await repo.create(request);
      ref.invalidate(getBarcodesProvider);
    });
  }

  Future<void> delete(String id) async {
    state = const AsyncValue.loading();
    final repo = ref.watch(barcodesRepoProvider);
    state = await AsyncValue.guard(
      () async {
        await repo.delete(id);
        ref.invalidate(getBarcodesProvider);
      },
    );
  }
}

// api/stock/barcode/List
@riverpod
class HasStockBarcodeLazy extends _$HasStockBarcodeLazy {
  @override
  FutureOr<bool?> build() => null;

  FutureOr<void> hasBarcode(String query) async {
    state = const AsyncValue.loading();
    final repo = ref.watch(barcodesRepoProvider);
    final cancelToken = ref.cancelToken();
    state = await AsyncValue.guard(() async {
      return await repo.hasBarcode(query, cancelToken: cancelToken);
    });
  }
}
