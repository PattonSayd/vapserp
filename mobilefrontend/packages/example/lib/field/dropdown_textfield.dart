import 'package:flutter/material.dart';
import 'package:ui_library/ui_library.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool isLoding = false;

  @override
  void initState() {
    super.initState();
    isLoding = true;
    Future.delayed(const Duration(seconds: 2)).then((s) {
      setState(() {
        isLoding = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dropdown Animation',
      home: GestureDetector(
        onTap: () {
          // Dismiss the keyboard when tapping outside the text field
          FocusScope.of(context).unfocus();
        },
        child: Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(title: const Text('Dropdown Animation')),
          body: Padding(
            padding: const EdgeInsets.all(16.0),
            child: DropdownTextField(
              loadOptions: () async {
                await Future.delayed(const Duration(seconds: 1));
                return [
                  'Option 1',
                  'Option 2',
                  'Option 3',
                  // ... и т.д.
                ];
              },
            ),
          ),
        ),
      ),
    );
  }
}

class DropdownTextField extends StatefulWidget {
  const DropdownTextField({
    super.key,
    this.topGap = 10,
    this.duration = const Duration(milliseconds: 150),
    this.loadOptions,
    this.loadingIndicator,
    this.initialValue = '',
  });

  final double topGap;
  final Duration duration;
  final Future<List<String>> Function()? loadOptions;
  final Widget? loadingIndicator;
  final String initialValue;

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

  bool isLoading = false;
  List<String>? options;
  bool _dropdownOpen = false;
  Future<List<String>>? _optionsFuture;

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
    if (_focusNode.hasFocus) {
      _showDropdown();
    } else {
      _removeDropdown();
    }
  }

  void _showDropdown() async {
    if (_overlayEntry != null || _dropdownOpen) return;
    _dropdownOpen = true;

    final renderBox = context.findRenderObject() as RenderBox;
    final offset = renderBox.localToGlobal(Offset.zero);

    isLoading = true;
    options = null;
    _optionsFuture = widget.loadOptions?.call();

    _overlayEntry = OverlayEntry(
      builder: (context) => Positioned(
        left: offset.dx,
        top: offset.dy + renderBox.size.height + widget.topGap,
        width: renderBox.size.width,
        child: FadeTransition(
          opacity: _opacity,
          child: SlideTransition(
            position: _offset,
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Theme.of(
                      context,
                    ).colorScheme.shadow.withValues(alpha: 0.2),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Material(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                child: StatefulBuilder(
                  builder: (context, setOverlayState) {
                    if (isLoading) {
                      // Асинхронно загружаем данные только один раз
                      _optionsFuture?.then((loadedOptions) {
                        if (!mounted) return;
                        setState(() {
                          options = loadedOptions;
                          isLoading = false;
                        });
                        setOverlayState(() {}); // обновить overlay
                      });
                      return widget.loadingIndicator ??
                          const SizedBox(
                            height: 50,
                            child: Center(child: CircularProgressIndicator()),
                          );
                    }
                    return _DropdownList(
                      options: options ?? [],
                      selected: _controller.text,
                      onSelected: (option) {
                        _controller.text = option;
                        _removeDropdown();
                        FocusScope.of(context).unfocus();
                      },
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      ),
    );

    Overlay.of(context).insert(_overlayEntry!);
    await Future.delayed(widget.duration);
    if (mounted) _animationController.forward(from: 0.0);
  }

  Future<void> _removeDropdown() async {
    if (_overlayEntry == null) return;
    await _animationController.reverse();
    _overlayEntry?.remove();
    _overlayEntry = null;
    _dropdownOpen = false;
  }

  @override
  void dispose() {
    _focusNode.removeListener(_handleFocusChange);
    _focusNode.dispose();
    _controller.dispose();
    _animationController.dispose();
    _removeDropdown();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AutoTextField(
      controller: _controller,
      focusNode: _focusNode,
      readOnly: true,
      decoration: const InputDecoration(
        hintText: 'Select option',
        suffixIcon: Icon(Icons.arrow_drop_down),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(8)),
        ),
      ),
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
      constraints: const BoxConstraints(maxHeight: 200),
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
