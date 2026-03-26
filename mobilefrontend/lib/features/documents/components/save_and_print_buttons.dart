import 'package:flutter/material.dart';

class SaveAndPrintButtons extends StatelessWidget {
  const SaveAndPrintButtons({
    super.key,
    required this.onSave,
    required this.onPrint,
  });

  final VoidCallback onSave;
  final VoidCallback onPrint;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        FilledButton(
          onPressed: onSave,
          child: const Text('Save'),
        ),
        const SizedBox(height: 8),
        FilledButton(
          onPressed: onPrint,
          style: theme.filledButtonTheme.style?.copyWith(
            backgroundColor: WidgetStatePropertyAll(
              theme.colorScheme.surface,
            ),
            foregroundColor: WidgetStatePropertyAll(
              theme.colorScheme.primary,
            ),
            side: WidgetStatePropertyAll(
              BorderSide(color: theme.colorScheme.primary),
            ),
          ),
          child: const Text('Print'),
        ),
      ],
    );
  }
}
