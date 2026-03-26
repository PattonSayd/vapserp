import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:ui_library/ui_library.dart';
import 'package:vaps_erp/features/sale_management/documents/sale_waybill/presentation/sale_waybill_main_screen.dart';
import 'package:vaps_erp/features/shared/popups/entry_popup.dart';

class EntryNamePopupBuilder extends StatefulWidget {
  const EntryNamePopupBuilder({
    super.key,
    this.initialValue,
    this.onRemove,
    required this.title,
    required this.labelText,
  });

  final String? initialValue;
  final VoidCallback? onRemove;
  final String title;
  final String labelText;

  @override
  State<EntryNamePopupBuilder> createState() => _EntryNamePopupBuilderState();
}

class _EntryNamePopupBuilderState extends State<EntryNamePopupBuilder> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late final TextEditingController _controller;

  bool get _isEditing => widget.initialValue != null;

  String get _text => _controller.text.trim();

  @override
  void initState() {
    _controller = TextEditingController(text: widget.initialValue);
    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return EntryPopup(
      title: widget.title,
      onConfirm: () {
        if (_formKey.currentState?.validate() ?? false) {
          if (_isEditing && _text == widget.initialValue) {
            context.pop();
          } else {
            context.pop(_controller.text.trim());
          }
        }
      },
      onRemove: widget.onRemove,
      child: Form(
        key: _formKey,
        child: SurfaceContainer(
          padding: const EdgeInsetsGeometry.symmetric(
            horizontal: 12,
            vertical: 4,
          ),
          child: Column(
            children: [
              AutoTextField(
                useClearAction: true,
                controller: _controller,
                decoration: InputDecoration(
                  labelText: widget.labelText,
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  errorBorder: InputBorder.none,
                  disabledBorder: InputBorder.none,
                  focusedErrorBorder: InputBorder.none,
                ),
                validator: (value) {
                  if (value == widget.initialValue) {
                    return null;
                  }
                  if (value == null || value.isEmpty) {
                    return 'This field is required';
                  }
                  return null;
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
