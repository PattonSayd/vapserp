import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vaps_erp/features/documents/models/form_state_base.dart';
import 'package:vaps_erp/features/products/domain/entities/product.dart';
part 'product_lines_provider.g.dart';

@riverpod
class ProductLinesController extends _$ProductLinesController {
  @override
  Map<String, ProductFormStateBase> build() => const {};

  ProductFormStateBase? getProductById(String productId) => state[productId];

  void setQuantity(
    ProductFormStateBase form, {
    required num qty,
  }) {
    final id = form.product.id;
    final current = state[id];

    if (qty <= 0) {
      if (current == null) return;
      _setState((lines) => lines.remove(id));
      return;
    }

    if (current == null) {
      state = {...state, id: form.copyWith(qtyCount: qty)};
      return;
    }

    _setState((lines) => lines[id] = current.copyWith(qtyCount: qty));
  }

  void remove(Product product) {
    if (!state.containsKey(product.id)) return;

    final newState = {...state}..remove(product.id);
    state = newState;
  }

  void clear() {
    state = const {};
  }

  void updateFormByState(ProductFormStateBase newState) {
    final id = newState.product.id;

    if (!state.containsKey(id)) {
      state = {...state, id: newState};
      return;
    }

    _setState((lines) {
      lines[id] = newState;
    });
  }

  void _setState(void Function(Map<String, ProductFormStateBase> lines) fn) {
    final newState = {...state};
    fn(newState);
    state = newState;
  }
}
