import 'package:flutter/material.dart';

/// Пример использования:
///
/// DropdownTextField(
///   options: const [
///     'Option 1',
///     'Option 2',
///     'Option 3',
///   ],
///   onChanged: (value) {
///     // ...
///   },
/// )

class DropdownTextField extends StatefulWidget {
  const DropdownTextField({
    super.key,
    required this.options,
    this.topGap = 10,
    this.duration = const Duration(milliseconds: 150),
    this.initialValue = '',
    this.decoration,
    this.onChanged,
    this.enabled = true,
  });

  /// Список опций, больше никаких Future.
  final List<String> options;

  final double topGap;
  final Duration duration;
  final String initialValue;
  final InputDecoration? decoration;
  final ValueChanged<String>? onChanged;
  final bool enabled;

  @override
  State<DropdownTextField> createState() => _DropdownTextFieldState();
}

class _DropdownTextFieldState extends State<DropdownTextField>
    with SingleTickerProviderStateMixin {
  late final TextEditingController _controller;
  final FocusNode _focusNode = FocusNode();
  OverlayEntry? _overlayEntry;

  late final AnimationController _animationController;
  late final Animation<double> _opacity;
  late final Animation<Offset> _offset;

  bool _dropdownOpen = false;

  @override
  void initState() {
    super.initState();

    _controller = TextEditingController(
      text: widget.initialValue,
    );

    _animationController = AnimationController(
      duration: widget.duration,
      vsync: this,
    );

    _opacity = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    );

    _offset =
        Tween<Offset>(
          begin: const Offset(0, 0.1),
          end: Offset.zero,
        ).animate(
          CurvedAnimation(
            parent: _animationController,
            curve: Curves.easeOut,
          ),
        );

    _focusNode.addListener(_handleFocusChange);
  }

  void _handleFocusChange() {
    if (!widget.enabled) return;

    if (_focusNode.hasFocus) {
      _showDropdown();
    } else {
      _removeDropdown();
    }
  }

  void _showDropdown() {
    if (_overlayEntry != null || _dropdownOpen) return;
    if (widget.options.isEmpty) return;

    _dropdownOpen = true;

    final renderBox = context.findRenderObject() as RenderBox;
    final offset = renderBox.localToGlobal(Offset.zero);
    final size = renderBox.size;

    final theme = Theme.of(context);
    final isLight = theme.brightness == Brightness.light;

    _overlayEntry = OverlayEntry(
      builder: (context) => Positioned(
        left: offset.dx,
        top: offset.dy + size.height + widget.topGap,
        width: size.width,
        child: FadeTransition(
          opacity: _opacity,
          child: SlideTransition(
            position: _offset,
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: theme.colorScheme.shadow.withValues(alpha: 0.1),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Material(
                color: isLight
                    ? theme.colorScheme.surfaceBright
                    : theme.colorScheme.surfaceContainerLow,
                borderRadius: BorderRadius.circular(20),
                child: _DropdownList(
                  options: widget.options,
                  selected: _controller.text,
                  onSelected: (option) {
                    _controller.text = option;
                    widget.onChanged?.call(option);
                    _removeDropdown();
                    FocusScope.of(context).unfocus();
                  },
                ),
              ),
            ),
          ),
        ),
      ),
    );

    Overlay.of(context).insert(_overlayEntry!);
    _animationController.forward(from: 0.0);
  }

  Future<void> _removeDropdown() async {
    if (_overlayEntry == null) return;

    _dropdownOpen = false;
    try {
      await _animationController.reverse();
    } catch (_) {
      // Может быть уже disposed, игнорируем.
    }

    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  @override
  void dispose() {
    _focusNode.removeListener(_handleFocusChange);
    _removeDropdown();
    _focusNode.dispose();
    _controller.dispose();
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final baseDecoration = widget.decoration ?? const InputDecoration();

    final effectiveDecoration = baseDecoration.copyWith(
      suffixIcon:
          baseDecoration.suffixIcon ??
          const Icon(
            Icons.arrow_drop_down,
          ),
    );

    return TextField(
      controller: _controller,
      focusNode: _focusNode,
      readOnly: true,
      enabled: widget.enabled,
      decoration: effectiveDecoration,
      onTap: () {
        if (!widget.enabled) return;
        if (_dropdownOpen) {
          _removeDropdown();
        } else {
          _focusNode.requestFocus();
        }
      },
    );
  }
}

class _DropdownList extends StatelessWidget {
  final List<String> options;
  final String selected;
  final ValueChanged<String> onSelected;

  const _DropdownList({
    required this.options,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ConstrainedBox(
      constraints: const BoxConstraints(maxHeight: 300),
      child: ListView.builder(
        padding: EdgeInsets.zero,
        shrinkWrap: true,
        itemCount: options.length,
        itemBuilder: (context, index) {
          final option = options[index];
          final isSelected = selected == option;
          return ListTile(
            title: Text(option),
            selected: isSelected,
            splashColor: Colors.transparent,
            selectedColor: theme.colorScheme.primary,
            enableFeedback: false,
            trailing: Icon(
              isSelected
                  ? Icons.check_circle_outline_rounded
                  : Icons.circle_outlined,
              size: 22,
              color: isSelected
                  ? theme.colorScheme.primary
                  : theme.colorScheme.onSurface.withValues(alpha: .2),
            ),
            onTap: () => onSelected(option),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
          );
        },
      ),
    );
  }
}
