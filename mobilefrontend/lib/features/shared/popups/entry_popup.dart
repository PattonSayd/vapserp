import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:ui_library/ui_library.dart';
import 'package:vaps_erp/features/shared/appbar/modal_appbar.dart';

enum EntryDialogType { create, edit }

@Deprecated('Use EntryPopup instead')
class EntryDialog extends StatelessWidget {
  const EntryDialog({
    super.key,
    required this.title,
    required this.child,
    required VoidCallback onConfirm,
    required VoidCallback onDismiss,
    VoidCallback? onClose,
    required EntryDialogType dialogType,
    bool isEdit = false,
  }) : _dialogType = dialogType,
       _onConfirm = onConfirm,
       _onClose = onClose,
       _onDismiss = onDismiss;

  const EntryDialog.create({
    super.key,
    required this.title,
    required this.child,
    required VoidCallback onConfirm,
    required VoidCallback onDismiss,
    VoidCallback? onClose,
  }) : _dialogType = EntryDialogType.create,
       _onConfirm = onConfirm,
       _onClose = onClose,
       _onDismiss = onDismiss;

  const EntryDialog.edit({
    super.key,
    required this.title,
    required this.child,
    required VoidCallback onConfirm,
    required VoidCallback onDismiss,
    VoidCallback? onClose,
  }) : _dialogType = EntryDialogType.edit,
       _onConfirm = onConfirm,
       _onClose = onClose,
       _onDismiss = onDismiss;

  final String title;
  final VoidCallback _onConfirm;
  final VoidCallback _onDismiss;
  final VoidCallback? _onClose;
  final EntryDialogType _dialogType;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Unfocus(
      child: Dialog(
        insetPadding: EdgeInsets.zero,
        constraints: const BoxConstraints(minWidth: 350, maxWidth: 350),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ModalAppBar(title: title, onClose: _onClose),
            Flexible(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
                child: child,
              ),
            ),
            _ActionButtons(
              onConfirm: _onConfirm,
              onDismiss: _onDismiss,
            ),
          ],
        ),
      ),
    );
  }
}

class EntryPopup extends StatelessWidget {
  final String title;
  final VoidCallback onConfirm;
  final VoidCallback? onDismiss;
  final VoidCallback? onRemove;
  final Widget child;

  const EntryPopup({
    super.key,
    required this.title,
    required this.onConfirm,
    this.onDismiss,
    this.onRemove,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Unfocus(
      child: Dialog(
        insetPadding: EdgeInsets.zero,
        constraints: const BoxConstraints(minWidth: 350, maxWidth: 350),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ModalAppBar(title: title, onClose: () => context.pop()),
            Flexible(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
                child: child,
              ),
            ),
            _ActionButtons(
              onConfirm: onConfirm,
              onDismiss: onDismiss,
              onRemove: onRemove,
            ),
          ],
        ),
      ),
    );
  }
}

class _ActionButtons extends StatelessWidget {
  const _ActionButtons({
    required this.onConfirm,
    this.onDismiss,
    this.onRemove,
  });

  final VoidCallback onConfirm;
  final VoidCallback? onDismiss;
  final VoidCallback? onRemove;

  @override
  Widget build(BuildContext context) {
    final buttonStyle = _ButtonStyleCreator(context);

    final deafultStyle = ButtonStyle(
      textStyle: buttonStyle.textStyle,
      padding: buttonStyle.padding,
    );

    late List<Widget> buttons;

    if (onRemove != null) {
      buttons = [
        Expanded(
          child: OutlinedButton(
            onPressed: onRemove,
            style: deafultStyle.merge(
              ButtonStyle(
                foregroundColor: buttonStyle.errorForegroundColor,
                side: buttonStyle.errorSide,
              ),
            ),
            child: const Text("Delete"),
          ),
        ),
        Expanded(
          child: FilledButton(
            onPressed: onConfirm,
            style: deafultStyle,
            child: const Text("Save"),
          ),
        ),
      ];
    } else {
      buttons = [
        Expanded(
          child: OutlinedButton(
            onPressed: onDismiss ?? () => context.pop(),
            style: deafultStyle.merge(
              ButtonStyle(
                side: buttonStyle.primarySide,
              ),
            ),
            child: const Text("Cancel"),
          ),
        ),
        Expanded(
          child: FilledButton(
            onPressed: onConfirm,
            style: deafultStyle,
            child: const Text("Add"),
          ),
        ),
      ];
    }

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
      child: Row(
        spacing: 10,
        children: buttons,
      ),
    );
  }
}

class _ButtonStyleCreator {
  _ButtonStyleCreator(this.context);

  final BuildContext context;
  late final ColorScheme _colors = Theme.of(context).colorScheme;

  WidgetStateProperty<TextStyle?> get textStyle =>
      WidgetStatePropertyAll<TextStyle?>(
        Theme.of(
          context,
        ).textTheme.labelLarge?.copyWith(
          fontWeight: FontWeight.w600,
          letterSpacing: 0.5,
        ),
      );

  WidgetStateProperty<Color?>? get primaryForegroundColor =>
      WidgetStateProperty.resolveWith((Set<WidgetState> states) {
        if (states.contains(WidgetState.disabled)) {
          return _colors.onSurface.withValues(alpha: .38);
        }
        return _colors.onPrimary;
      });

  WidgetStateProperty<Color?>? get errorForegroundColor =>
      WidgetStateProperty.resolveWith((Set<WidgetState> states) {
        if (states.contains(WidgetState.disabled)) {
          return _colors.onSurface.withValues(alpha: .38);
        }
        return _colors.error;
      });

  WidgetStateProperty<BorderSide>? get primarySide =>
      WidgetStateProperty.resolveWith((Set<WidgetState> states) {
        if (states.contains(WidgetState.disabled)) {
          return BorderSide(color: _colors.onSurface.withValues(alpha: .12));
        }
        if (states.contains(WidgetState.focused)) {
          return BorderSide(color: _colors.primary);
        }
        return BorderSide(color: _colors.primary);
      });

  WidgetStateProperty<BorderSide>? get errorSide =>
      WidgetStateProperty.resolveWith((Set<WidgetState> states) {
        if (states.contains(WidgetState.disabled)) {
          return BorderSide(color: _colors.onSurface.withValues(alpha: .12));
        }
        if (states.contains(WidgetState.focused)) {
          return BorderSide(color: _colors.error);
        }
        return BorderSide(color: _colors.error);
      });

  WidgetStateProperty<EdgeInsetsGeometry>? get padding =>
      const WidgetStatePropertyAll<EdgeInsetsGeometry>(
        EdgeInsets.symmetric(vertical: 16),
      );
}
