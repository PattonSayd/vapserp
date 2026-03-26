// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';

// // StateNotifier для основного состояния (сохраненные выбранные элементы)
// class SavedCheckboxNotifier extends StateNotifier<Set<String>> {
//   SavedCheckboxNotifier() : super(<String>{});

//   // Применить временные изменения
//   void applyChanges(Set<String> tempState) {
//     state = Set<String>.from(tempState);
//   }

//   // Очистить все сохраненные
//   void clear() {
//     state = <String>{};
//   }

//   // Получить список сохраненных ID
//   List<String> getSavedIds() {
//     return state.toList();
//   }

//   // Проверить, сохранен ли продукт
//   bool isSaved(String productId) {
//     return state.contains(productId);
//   }

//   // Получить количество сохраненных элементов
//   int get savedCount {
//     return state.length;
//   }
// }

// // StateNotifier для временного состояния (пока пользователь выбирает)
// class TempCheckboxNotifier extends StateNotifier<Set<String>> {
//   TempCheckboxNotifier() : super(<String>{});

//   // Инициализировать временное состояние из сохраненного
//   void initFromSaved(Set<String> savedState) {
//     state = Set<String>.from(savedState);
//   }

//   // Переключить состояние checkbox для конкретного продукта
//   void toggle(String productId) {
//     final newState = Set<String>.from(state);
//     if (newState.contains(productId)) {
//       newState.remove(productId);
//     } else {
//       newState.add(productId);
//     }
//     state = newState;
//   }

//   // Установить конкретное значение для продукта
//   void setValue(String productId, bool value) {
//     final newState = Set<String>.from(state);
//     if (value) {
//       newState.add(productId);
//     } else {
//       newState.remove(productId);
//     }
//     state = newState;
//   }

//   // Добавить продукт в выбранные
//   void select(String productId) {
//     state = {...state, productId};
//   }

//   // Удалить продукт из выбранных
//   void deselect(String productId) {
//     final newState = Set<String>.from(state);
//     newState.remove(productId);
//     state = newState;
//   }

//   // Выбрать все продукты
//   void selectAll(List<String> productIds) {
//     state = {...state, ...productIds};
//   }

//   // Снять выделение со всех продуктов
//   void deselectAll(List<String> productIds) {
//     final newState = Set<String>.from(state);
//     for (String id in productIds) {
//       newState.remove(id);
//     }
//     state = newState;
//   }

//   // Очистить временное состояние
//   void clear() {
//     state = <String>{};
//   }

//   // Сбросить к сохраненному состоянию
//   void reset(Set<String> savedState) {
//     state = Set<String>.from(savedState);
//   }

//   // Получить список выбранных ID продуктов
//   List<String> getSelectedIds() {
//     return state.toList();
//   }

//   // Проверить, выбран ли продукт
//   bool isSelected(String productId) {
//     return state.contains(productId);
//   }

//   // Получить количество выбранных элементов
//   int get selectedCount {
//     return state.length;
//   }

//   // Проверить, есть ли изменения по сравнению с сохраненным состоянием
//   bool hasChanges(Set<String> savedState) {
//     return !const DeepCollectionEquality().equals(state, savedState);
//   }
// }

// // Импорт для DeepCollectionEquality
// import 'package:collection/collection.dart';

// // Провайдеры

// // Основной провайдер сохраненного состояния
// final savedCheckboxProvider = StateNotifierProvider<SavedCheckboxNotifier, Set<String>>(
//   (ref) => SavedCheckboxNotifier(),
// );

// // Провайдер временного состояния
// final tempCheckboxProvider = StateNotifierProvider<TempCheckboxNotifier, Set<String>>(
//   (ref) => TempCheckboxNotifier(),
// );

// // Провайдер для получения списка сохраненных ID
// final savedProductIdsProvider = Provider<List<String>>((ref) {
//   final savedSet = ref.watch(savedCheckboxProvider);
//   return savedSet.toList();
// });

// // Провайдер для получения списка временно выбранных ID
// final tempProductIdsProvider = Provider<List<String>>((ref) {
//   final tempSet = ref.watch(tempCheckboxProvider);
//   return tempSet.toList();
// });

// // Провайдер для получения количества сохраненных элементов
// final savedCountProvider = Provider<int>((ref) {
//   final savedSet = ref.watch(savedCheckboxProvider);
//   return savedSet.length;
// });

// // Провайдер для получения количества временно выбранных элементов
// final tempCountProvider = Provider<int>((ref) {
//   final tempSet = ref.watch(tempCheckboxProvider);
//   return tempSet.length;
// });

// // Провайдер для проверки, выбран ли конкретный продукт временно
// final isTempSelectedProvider = Provider.family<bool, String>((ref, productId) {
//   final tempSet = ref.watch(tempCheckboxProvider);
//   return tempSet.contains(productId);
// });

// // Провайдер для проверки, сохранен ли конкретный продукт
// final isSavedSelectedProvider = Provider.family<bool, String>((ref, productId) {
//   final savedSet = ref.watch(savedCheckboxProvider);
//   return savedSet.contains(productId);
// });

// // Провайдер для проверки наличия несохраненных изменений
// final hasUnsavedChangesProvider = Provider<bool>((ref) {
//   final savedSet = ref.watch(savedCheckboxProvider);
//   final tempSet = ref.watch(tempCheckboxProvider);
//   return !const DeepCollectionEquality().equals(savedSet, tempSet);
// });

// // Провайдер-менеджер для управления состояниями
// final checkboxManagerProvider = Provider<CheckboxManager>((ref) {
//   return CheckboxManager(ref);
// });

// // Класс-менеджер для удобного управления состояниями
// class CheckboxManager {
//   final Ref ref;

//   CheckboxManager(this.ref);

//   // Инициализировать временное состояние из сохраненного (при открытии BottomSheet)
//   void initTempState() {
//     final savedState = ref.read(savedCheckboxProvider);
//     ref.read(tempCheckboxProvider.notifier).initFromSaved(savedState);
//   }

//   // Применить временные изменения (при нажатии Apply)
//   void applyChanges() {
//     final tempState = ref.read(tempCheckboxProvider);
//     ref.read(savedCheckboxProvider.notifier).applyChanges(tempState);
//   }

//   // Отменить изменения (при нажатии Cancel)
//   void cancelChanges() {
//     final savedState = ref.read(savedCheckboxProvider);
//     ref.read(tempCheckboxProvider.notifier).reset(savedState);
//   }

//   // Получить временные изменения
//   TempCheckboxNotifier get tempNotifier => ref.read(tempCheckboxProvider.notifier);

//   // Получить сохраненные данные
//   SavedCheckboxNotifier get savedNotifier => ref.read(savedCheckboxProvider.notifier);

//   // Проверить, есть ли несохраненные изменения
//   bool get hasUnsavedChanges => ref.read(hasUnsavedChangesProvider);
// }

// // Пример использования в виджете
// class ExampleBottomSheet extends ConsumerStatefulWidget {
//   @override
//   ConsumerState<ExampleBottomSheet> createState() => _ExampleBottomSheetState();
// }

// class _ExampleBottomSheetState extends ConsumerState<ExampleBottomSheet> {
//   @override
//   void initState() {
//     super.initState();
//     // Инициализируем временное состояние при открытии BottomSheet
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       ref.read(checkboxManagerProvider).initTempState();
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     final tempCount = ref.watch(tempCountProvider);
//     final hasChanges = ref.watch(hasUnsavedChangesProvider);
//     final manager = ref.read(checkboxManagerProvider);

//     return Container(
//       padding: EdgeInsets.all(16),
//       child: Column(
//         children: [
//           Text('Временно выбрано: $tempCount'),
//           if (hasChanges)
//             Text(
//               'Есть несохраненные изменения',
//               style: TextStyle(color: Colors.orange),
//             ),
          
//           // Список с checkbox'ами
//           Expanded(
//             child: ListView.builder(
//               itemCount: 5,
//               itemBuilder: (context, index) {
//                 final productId = 'product_$index';
//                 final isTempSelected = ref.watch(isTempSelectedProvider(productId));
                
//                 return CheckboxListTile(
//                   title: Text('Product $index'),
//                   value: isTempSelected,
//                   onChanged: (value) {
//                     // Изменяем только временное состояние
//                     manager.tempNotifier.toggle(productId);
//                   },
//                 );
//               },
//             ),
//           ),
          
//           // Кнопки действий
//           Row(
//             children: [
//               Expanded(
//                 child: TextButton(
//                   onPressed: () {
//                     // Отменить изменения и закрыть
//                     manager.cancelChanges();
//                     Navigator.pop(context);
//                   },
//                   child: Text('Cancel'),
//                 ),
//               ),
//               SizedBox(width: 16),
//               Expanded(
//                 child: ElevatedButton(
//                   onPressed: tempCount > 0
//                       ? () {
//                           // Применить изменения и закрыть
//                           manager.applyChanges();
//                           Navigator.pop(context);
//                         }
//                       : null,
//                   child: Text('Apply ($tempCount)'),
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }