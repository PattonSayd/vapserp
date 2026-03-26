import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

extension RouterExtensions on BuildContext {
  Future<T?> pushAndUnfocus<T>(PageRouteInfo<T?> route) {
    FocusManager.instance.primaryFocus?.unfocus();
    return pushRoute(route);
  }
}
