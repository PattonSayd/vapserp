import 'package:flutter/material.dart';

class CheckCircleIndicator extends StatelessWidget {
  const CheckCircleIndicator({super.key, this.isSelected = false});

  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return isSelected
        ? Icon(
            Icons.check_circle_rounded,
            color: Theme.of(context).colorScheme.primary,
          )
        : const Icon(Icons.circle_outlined);
  }
}
