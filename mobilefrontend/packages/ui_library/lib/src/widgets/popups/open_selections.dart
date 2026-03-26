import 'package:flutter/material.dart';

Future<void> openModalSelection<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  required void Function(T value) onSelection,
  bool isScrollControlled = true,
  bool useRootNavigator = false,
  useSafeArea = true,
  String? routeName,
  Duration selectionDelay = const Duration(milliseconds: 180),
}) async {
  final value = await showModalBottomSheet<T>(
    context: context,
    builder: builder,
    useSafeArea: useSafeArea,
    useRootNavigator: useRootNavigator,
    clipBehavior: Clip.antiAlias,
    isScrollControlled: isScrollControlled,
    routeSettings: RouteSettings(
      name: routeName,
    ),
  );

  // wait for the dialog to hide
  await Future.delayed(selectionDelay);
  if (value != null) {
    onSelection(value);
  }
}

Future<T?> openBottomSelection<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  bool isScrollControlled = true,
  bool useRootNavigator = false,
  useSafeArea = true,
  String? routeName,
  Duration selectionDelay = const Duration(milliseconds: 180),
}) async {
  final value = await showModalBottomSheet<T>(
    context: context,
    builder: builder,
    useSafeArea: useSafeArea,
    useRootNavigator: useRootNavigator,
    clipBehavior: Clip.antiAlias,
    isScrollControlled: isScrollControlled,
    routeSettings: RouteSettings(name: routeName),
  );

  // wait for the dialog to hide
  await Future.delayed(selectionDelay);
  return value;
}
