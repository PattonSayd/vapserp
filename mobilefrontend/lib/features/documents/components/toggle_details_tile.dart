import 'package:flutter/material.dart';

class ToggleDetailsTile extends StatelessWidget {
  const ToggleDetailsTile(
    this.toggle, {
    super.key,
  });
  final ValueNotifier<bool> toggle;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return ListTile(
      visualDensity: VisualDensity.compact,
      contentPadding: const EdgeInsets.symmetric(horizontal: 4, vertical: 0),
      dense: true,
      title: Text(
        'Details',
        style: TextStyle(
          fontSize: theme.textTheme.bodyLarge?.fontSize,
          fontWeight: FontWeight.w600,
          color: theme.colorScheme.primary,
        ),
      ),
      onTap: () {
        toggle.value = !toggle.value;
      },
      trailing: ValueListenableBuilder<bool>(
        valueListenable: toggle,
        builder: (context, isExpanded, child) {
          return AnimatedRotation(
            duration: Durations.short4,
            turns: isExpanded ? 0.5 : 0.0,
            curve: Curves.easeInOut,
            child: Icon(
              Icons.expand_more_rounded,
              color: Theme.of(context).colorScheme.primary,
            ),
          );
        },
      ),
    );
  }
}
