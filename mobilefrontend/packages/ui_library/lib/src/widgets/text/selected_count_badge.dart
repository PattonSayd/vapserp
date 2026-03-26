import 'package:flutter/material.dart';

class SelectedCountBadge extends StatelessWidget {
  final int count;

  const SelectedCountBadge({super.key, required this.count});

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 300),
      transitionBuilder: (child, animation) {
        return ScaleTransition(
          scale: animation,
          child: FadeTransition(
            opacity: animation,
            child: child,
          ),
        );
      },
      child: count == 0
          ? const SizedBox.shrink()
          : Text(
              '$count',
              key: ValueKey(count),
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
    );
  }
}
