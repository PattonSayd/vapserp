import 'package:flutter/material.dart';
import 'package:ui_library/ui_library.dart';

class ModalAppBar extends StatelessWidget {
  const ModalAppBar({
    super.key,
    required this.title,
    required VoidCallback? onClose,
  }) : _onClose = onClose;

  final String title;
  final VoidCallback? _onClose;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 12, 6),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          RoundedIconButton(
            onPressed: _onClose,
            icon: const Icon(Icons.clear),
            buttonType: IconButtonType.closeButton,
          ),
        ],
      ),
    );
  }
}
