import 'package:flutter/material.dart';

class GroupFilterChip extends StatelessWidget {
  const GroupFilterChip({
    super.key,
    required this.label,
    this.onSelected,
    required this.selected,
    this.onDeleted,
  });

  final String label;
  final ValueChanged<bool>? onSelected;
  final bool selected;
  final VoidCallback? onDeleted;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return FilterChip(
      avatar: Icon(
        Icons.filter_list,
        color: selected
            ? theme.colorScheme.primary
            : theme.colorScheme.onSurface,
      ),
      clipBehavior: Clip.hardEdge,
      selected: selected,
      deleteIcon: const Icon(Icons.close),
      onDeleted: selected ? onDeleted : null,
      label: Text(
        label,
        style: TextStyle(
          color: selected ? theme.colorScheme.primary : null,
          fontWeight: selected ? FontWeight.w500 : FontWeight.normal,
        ),
      ),
      onSelected: onSelected,
    );
  }
}
