import 'package:example/nested_navigation_botton_sheet_example.dart';
import 'package:flutter/material.dart';

class FilterFilledButton extends StatelessWidget {
  const FilterFilledButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return IconButton.filled(
      style: IconButton.styleFrom(
        fixedSize: const Size(50, 50),
        backgroundColor: scheme.surfaceBright,
        foregroundColor: scheme.onSurface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
          side: BorderSide(
            color: scheme.outline,
          ),
        ),
      ),
      // styl
      onPressed: () {
        showTopSheet(
          context,
          const NavigationBottomSheet(),
        );
      },
      icon: const Icon(
        Icons.filter_list,
        size: 28,
      ),
    );
  }
}

Future<void> showTopSheet(BuildContext context, Widget child) {
  return showGeneralDialog(
    context: context,
    barrierDismissible: true,
    useRootNavigator: false,
    routeSettings: const RouteSettings(name: 'topSheet'),
    barrierLabel: "Dismiss",
    pageBuilder: (context, anim1, anim2) {
      return Align(
        alignment: Alignment.topCenter,
        child: Material(
          borderRadius: const BorderRadius.vertical(
            bottom: Radius.circular(16),
          ),
          child: child,
        ),
      );
    },
    transitionBuilder: (context, anim1, anim2, child) {
      return SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, -1),
          end: Offset.zero,
        ).animate(anim1),
        child: child,
      );
    },
  );
}
