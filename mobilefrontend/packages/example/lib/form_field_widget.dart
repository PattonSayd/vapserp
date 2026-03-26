import 'package:flutter/material.dart';

class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: FormField<User>(
        validator: (value) {
          if (value == null) {
            return 'Please select a user.';
          }
          return null;
        },

        builder: (state) {
          final s = state.value;
          final label = s == null ? '' : s.name;

          return InkWell(
            onTap: () {
              final selectedUser = const User('John Doe', true);
              // Если пользователь выбрал что-то — обновляем FormField
              state.didChange(selectedUser);
              state.validate();
            },
            child: InputDecorator(
              decoration: InputDecoration(
                error: const Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.error_outline,
                      color: Colors.redAccent,
                      size: 18,
                    ),
                    SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        'Пожалуйста, выберите пользователя',
                        style: TextStyle(
                          color: Colors.redAccent,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),

                suffixIcon: TextButton(
                  onPressed: () {
                    state.didChange(null);
                  },
                  child: const Icon(Icons.clear),
                ),
                hintText: 'Select User',
                // label: const Text('data'),
                errorText: state.errorText,
              ),
              isEmpty: s == null,
              child: Text(
                label,
                style: TextStyle(
                  color: s == null ? Colors.grey : Colors.black,
                ),
              ),
            ),
          );
        },
        initialValue: const User('Reainboll', true),
      ),
    );
  }
}

class User {
  final String name;
  final bool isActive;

  const User(this.name, this.isActive);
}


// ValueFormField<Customer>(
//             validator: (value) {
//               if (value == null) {
//                 return 'This field is required';
//               }
//               return null;
//             },
//             // initialValue: StockTransferType.retail,
//             displayStringForValue: (value) => value.name,
//             onPick: (context, value) async {
//               final a = await showModalBottomSheet<Customer>(
//                 context: context,
//                 isScrollControlled: true,
//                 builder: (context) {
//                   final theme = Theme.of(context);
//                   return SafeArea(
//                     child: SearchableSheetBuilder(
//                       contentBuilder: (query) =>
//                           PagedListBuilderListener<Customer>(
//                             itemCountListenable: (ref) => ref
//                                 .watch(
//                                   getCustomersProvider((
//                                     page: 0,
//                                     query: query,
//                                   )),
//                                 )
//                                 .whenData(
//                                   (data) => data.pagination.totalElements,
//                                 ),
//                             pageListenable: (ref, page) => ref.watch(
//                               getCustomersProvider((
//                                 page: 0,
//                                 query: query,
//                               )),
//                             ),
//                             itemBuilder: (query, ref, item) {
//                               final isSelected = value?.id == item.id;
//                               return ListTile(
//                                 title: Text(item.displayName),
//                                 trailing: CheckCircleIndicator(
//                                   isSelected: isSelected,
//                                 ),
//                                 onTap: () {
//                                   context.pop(item);
//                                 },
//                               );
//                             },
//                             separatorBuilder: (_, __) =>
//                                 const Divider(height: 0),
//                             paginationLoading: () => SizedBox(
//                               height: 40,
//                               child: DecoratedBox(
//                                 decoration: BoxDecoration(
//                                   color: theme.colorScheme.surface,
//                                 ),
//                               ),
//                             ),
//                             error: (e, st) => SliverFillRemaining(
//                               child: Center(
//                                 child: Text('Error: $e'),
//                               ),
//                             ),
//                             loading: () {
//                               return const SliverFillRemaining(
//                                 child: Center(
//                                   child: BlinkingLoading(),
//                                 ),
//                               );
//                             },
//                           ),
//                     ),
//                   );
//                 },
//               );

//               await Future.delayed(const Duration(milliseconds: 300));

//               return a;
//             },

//             decoration: const InputDecoration(
//               hintText: 'Select Document No',
//             ),
//           )