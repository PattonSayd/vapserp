import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final bool _debug = !kReleaseMode && true;

class FilterOptions extends Notifier<Set<String>> {
  final Set<String> defaultValue;

  FilterOptions({required this.defaultValue});

  @override
  Set<String> build() {
    state = defaultValue;

    ref.onDispose(() {
      if (_debug) {
        debugPrint('FilterOptions disposed');
      }
    });

    return state;
  }

  // Переключить состояние checkbox для конкретного продукта
  void toggle(String id) {
    final newState = Set<String>.from(state);
    if (newState.contains(id)) {
      newState.remove(id);
    } else {
      newState.add(id);
    }
    state = newState;
  }

  // Установить конкретное значение для продукта
  void setValue(String id, bool value) {
    final newState = Set<String>.from(state);
    if (value) {
      newState.add(id);
    } else {
      newState.remove(id);
    }
    state = newState;
  }

  // Добавить продукт в выбранные
  void select(String id) {
    state = {...state, id};
  }

  // Удалить продукт из выбранных
  void deselect(String id) {
    final newState = Set<String>.from(state);
    newState.remove(id);
    state = newState;
  }

  // Выбрать все продукты
  void selectAll(List<String> ids) {
    state = {...state, ...ids};
  }

  // Снять выделение со всех продуктов
  void deselectAll(List<String> ids) {
    final newState = Set<String>.from(state);
    for (String id in ids) {
      newState.remove(id);
    }
    state = newState;
  }

  // Очистить состояние
  void reset() {
    state = <String>{};
  }

  // Получить список выбранных ID продуктов
  List<String> getSelectedIds() {
    return state.toList();
  }

  // Получить количество выбранных элементов
  int get selectedCount {
    return state.length;
  }

  // Проверить, есть ли выбранные элементы
  bool get hasSelected {
    return state.isNotEmpty;
  }

  // Получить Set выбранных ID (для удобства)
  Set<String> get selectedSet {
    return Set<String>.from(state);
  }
}
