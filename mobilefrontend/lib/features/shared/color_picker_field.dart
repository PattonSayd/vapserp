import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';

class ColorPickerField extends StatefulWidget {
  final Color? initialColor;
  final void Function(Color color)? onColorChanged;
  final Widget buttonText;
  final TextEditingController? hexInputController;

  const ColorPickerField({
    super.key,
    this.initialColor,
    this.onColorChanged,
    this.buttonText = const Text('Select'),
    this.hexInputController,
  });

  @override
  State<ColorPickerField> createState() => _ColorPickerFieldState();
}

class _ColorPickerFieldState extends State<ColorPickerField> {
  late final ValueNotifier<Color> _selectedColor;

  @override
  void initState() {
    super.initState();
    _selectedColor = ValueNotifier<Color>(
      widget.initialColor ?? Colors.blue,
    );
  }

  final defaultColors = [
    Colors.black,
    Colors.white,
    Colors.grey,
    Colors.red,
    Colors.green,
    Colors.blue,
    Colors.orange,
    Colors.purple,
    Colors.yellow,
  ];

  void _onColorChanged(Color color) {
    _selectedColor.value = color;
    widget.onColorChanged?.call(color);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      clipBehavior: Clip.antiAlias,
      actions: [
        FilledButton(
          style: FilledButton.styleFrom(),
          onPressed: () {
            context.pop(_selectedColor.value);
          },
          child: widget.buttonText,
        ),
      ],
      titlePadding: const EdgeInsets.all(0),
      contentPadding: const EdgeInsets.all(0),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(30),
      ),
      content: SingleChildScrollView(
        child: ValueListenableBuilder(
          valueListenable: _selectedColor,
          builder: (context, value, child) {
            return ColorPicker(
              enableAlpha: false,
              pickerColor: value,
              onColorChanged: _onColorChanged,
              colorPickerWidth: 300,
              pickerAreaHeightPercent: 0.7,
              labelTypes: const [],
              displayThumbColor: true,
              pickerAreaBorderRadius: const BorderRadius.only(
                topLeft: Radius.circular(2),
                topRight: Radius.circular(2),
              ),
              hexInputBar: true,
              hexInputController: widget.hexInputController,
              colorHistory: defaultColors,
              onHistoryChanged: (x) {},
            );
          },
        ),
      ),
    );
  }
}
