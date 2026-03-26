import 'package:auto_route/auto_route.dart';
import 'package:vaps_erp/app/router/builders/transitions_builder.dart';

class BottomRoute extends CustomRoute {
  BottomRoute({
    required super.page,
    required super.path,
  }) : super(
         transitionsBuilder: cupertinoFullscreenDialogTransition,
         duration: const Duration(milliseconds: 250),
       );
}
