import 'dart:ui' as ui show BoxHeightStyle, BoxWidthStyle;

import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

export 'package:flutter/services.dart' show SmartDashesType, SmartQuotesType;

class ZeroFallbackFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    // если пользователь удалил всё → вернуть "0"
    if (newValue.text.isEmpty) {
      return const TextEditingValue(
        text: "0",
        selection: TextSelection.collapsed(offset: 1),
      );
    }

    return newValue;
  }
}

/// Заменяет запятую на точку (для локалей, где вводят `,`)
class CommaToDotFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final text = newValue.text.replaceAll(',', '.');
    return newValue.copyWith(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }
}

/// Разрешаем только число с максимум 2 знаком после точки:
class OneDecimalInputFormatter extends TextInputFormatter {
  final _regExp = RegExp(r'^\d*\.?\d{0,2}$');

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    if (newValue.text.isEmpty) {
      return newValue;
    }

    if (_regExp.hasMatch(newValue.text)) {
      return newValue;
    }

    return oldValue;
  }
}

class QuantityFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    var text = newValue.text;

    // Не даём полностью удалить "0"
    if (text.isEmpty) {
      return newValue.copyWith(
        text: '0',
        selection: const TextSelection.collapsed(offset: 1),
      );
    }

    // Разрешаем только цифры и ОДНУ точку
    final valid = RegExp(r'^\d*\.?\d*$');
    if (!valid.hasMatch(text)) {
      return oldValue;
    }

    // Если пользователь ввёл просто ".", превращаем в "0."
    if (text == '.') {
      text = '0.';
    }

    // 4. Нормализуем ведущие нули
    //    - "0"        -> "0"      (оставляем)
    //    - "0.xxx"    -> "0.xxx"  (оставляем)
    //    - "01"       -> "1"
    //    - "0042"     -> "42"
    if (text.length > 1 && text.startsWith('0') && !text.startsWith('0.')) {
      text = text.replaceFirst(RegExp(r'^0+'), '');
      if (text.isEmpty) {
        text = '0';
      }
    }

    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }
}

class MinMaxClampFormatter extends TextInputFormatter {
  MinMaxClampFormatter({required this.min, required this.max})
    : assert(min <= max);

  final double min;
  final double max;

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final raw = newValue.text.trim();
    if (raw.isEmpty) return newValue;

    final normalized = raw.replaceAll(',', '.');
    final parsed = double.tryParse(normalized);
    if (parsed == null) return oldValue;

    final clamped = parsed.clamp(min, max).toDouble();

    if (clamped == parsed) return newValue;

    final outText = clamped.toString();

    return TextEditingValue(
      text: outText,
      selection: TextSelection.collapsed(offset: outText.length),
      composing: TextRange.empty,
    );
  }
}

class MaxValueFormatter extends TextInputFormatter {
  final double max;
  const MaxValueFormatter(this.max);

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    var text = newValue.text;

    if (text.isEmpty) return newValue;

    if (text == '.' || text.endsWith('.')) {
      return newValue.copyWith(
        text: text,
        selection: TextSelection.collapsed(offset: text.length),
        composing: TextRange.empty,
      );
    }

    final number = double.tryParse(text);
    if (number == null) return oldValue;

    if (number > max) return oldValue;

    return newValue.copyWith(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
      composing: TextRange.empty,
    );
  }
}

class RemoveLeadingZerosFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    String text = newValue.text;

    if (text.isEmpty) return newValue;

    // При первом вводе "0" сразу заменяем на "1"
    if (text == '0') {
      text = '1';
    }
    // Если длина > 1 и начинается с 0 — убираем ведущие нули
    else if (text.length > 1 && text.startsWith('0')) {
      text = text.replaceFirst(RegExp(r'^0+'), '');

      // На всякий случай: если всё стерлось (например "000" → "")
      if (text.isEmpty) {
        text = '1';
      }
    }

    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }
}

class DecimalFixedFormatter extends TextInputFormatter {
  DecimalFixedFormatter({this.decimalPlaces = 2}) : assert(decimalPlaces >= 0);

  final int decimalPlaces;

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    var text = newValue.text;

    if (text.isEmpty) {
      return newValue.copyWith(text: text);
    }

    // Разрешаем только цифры и точки
    if (!RegExp(r'^\d*\.?\d*$').hasMatch(text)) {
      return oldValue;
    }

    // Только одна точка
    final firstDot = text.indexOf('.');
    if (firstDot != -1) {
      final secondDot = text.indexOf('.', firstDot + 1);
      if (secondDot != -1) return oldValue;

      final decimals = text.length - firstDot - 1;
      if (decimals > decimalPlaces) return oldValue;
    }

    return newValue.copyWith(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
      composing: TextRange.empty,
    );
  }
}

@Deprecated('remove it in future')
final decimalFormatter4Digits = const _DecimalTextInputFormatter(
  decimalRange: 4,
);

@Deprecated('remove it in future')
class _DecimalTextInputFormatter extends TextInputFormatter {
  final int decimalRange;

  const _DecimalTextInputFormatter({this.decimalRange = 2});

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    String text = newValue.text.replaceAll(',', '.'); // заменяем , на .

    if (text.isEmpty) return newValue;

    final regex = RegExp(r'^\d*\.?\d*$');
    if (!regex.hasMatch(text)) {
      return oldValue;
    }

    if (text.contains('.') && text.split('.')[1].length > decimalRange) {
      return oldValue;
    }

    return newValue.copyWith(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }
}

/// Запрещает ввод только пробелов.
/// Если юзер попытается ввести строку, состоящую только из пробелов, они не будут сохранены.
/// Но пробелы внутри текста ("hello world") останутся.
final noOnlyWhitespaceFormatter = FilteringTextInputFormatter.deny(
  RegExp(r'^\s+$'),
);

class AutoTextField extends FormField<String> {
  AutoTextField({
    super.key,
    this.groupId = EditableText,
    this.controller,
    String? initialValue,
    FocusNode? focusNode,
    super.forceErrorText,
    bool useClearAction = false,
    InputDecoration? decoration = const InputDecoration(),
    TextInputType? keyboardType,
    TextCapitalization textCapitalization = TextCapitalization.none,
    TextInputAction? textInputAction,
    TextStyle? style,
    StrutStyle? strutStyle,
    TextDirection? textDirection,
    TextAlign textAlign = TextAlign.start,
    TextAlignVertical? textAlignVertical,
    bool autofocus = false,
    bool readOnly = false,
    bool? showCursor,
    String obscuringCharacter = '•',
    bool obscureText = false,
    bool autocorrect = true,
    SmartDashesType? smartDashesType,
    SmartQuotesType? smartQuotesType,
    bool enableSuggestions = true,
    MaxLengthEnforcement? maxLengthEnforcement,
    int? maxLines = 1,
    int? minLines,
    bool expands = false,
    int? maxLength,
    this.onChanged,
    GestureTapCallback? onTap,
    bool onTapAlwaysCalled = false,
    TapRegionCallback? onTapOutside,
    TapRegionUpCallback? onTapUpOutside,
    VoidCallback? onEditingComplete,
    ValueChanged<String>? onFieldSubmitted,
    super.onSaved,
    super.validator,
    super.errorBuilder,
    List<TextInputFormatter>? inputFormatters,
    bool? enabled,
    bool? ignorePointers,
    double cursorWidth = 2.0,
    double? cursorHeight,
    Radius? cursorRadius,
    Color? cursorColor,
    Color? cursorErrorColor,
    Brightness? keyboardAppearance,
    EdgeInsets scrollPadding = const EdgeInsets.all(20.0),
    bool? enableInteractiveSelection,
    bool? selectAllOnFocus,
    TextSelectionControls? selectionControls,
    InputCounterWidgetBuilder? buildCounter,
    ScrollPhysics? scrollPhysics,
    Iterable<String>? autofillHints,
    AutovalidateMode? autovalidateMode,
    ScrollController? scrollController,
    super.restorationId,
    bool enableIMEPersonalizedLearning = true,
    MouseCursor? mouseCursor,
    EditableTextContextMenuBuilder? contextMenuBuilder =
        _defaultContextMenuBuilder,
    SpellCheckConfiguration? spellCheckConfiguration,
    TextMagnifierConfiguration? magnifierConfiguration,
    UndoHistoryController? undoController,
    AppPrivateCommandCallback? onAppPrivateCommand,
    bool? cursorOpacityAnimates,
    ui.BoxHeightStyle? selectionHeightStyle,
    ui.BoxWidthStyle? selectionWidthStyle,
    DragStartBehavior dragStartBehavior = DragStartBehavior.start,
    ContentInsertionConfiguration? contentInsertionConfiguration,
    WidgetStatesController? statesController,
    Clip clipBehavior = Clip.hardEdge,
    bool stylusHandwritingEnabled =
        EditableText.defaultStylusHandwritingEnabled,
    bool canRequestFocus = true,
    List<Locale>? hintLocales,
  }) : assert(initialValue == null || controller == null),
       assert(obscuringCharacter.length == 1),
       assert(maxLines == null || maxLines > 0),
       assert(minLines == null || minLines > 0),
       assert(
         (maxLines == null) || (minLines == null) || (maxLines >= minLines),
         "minLines can't be greater than maxLines",
       ),
       assert(
         !expands || (maxLines == null && minLines == null),
         'minLines and maxLines must be null when expands is true.',
       ),
       assert(
         !obscureText || maxLines == 1,
         'Obscured fields cannot be multiline.',
       ),
       assert(
         maxLength == null ||
             maxLength == TextField.noMaxLength ||
             maxLength > 0,
       ),
       super(
         initialValue: controller != null
             ? controller.text
             : (initialValue ?? ''),
         enabled: enabled ?? decoration?.enabled ?? true,
         autovalidateMode: autovalidateMode ?? AutovalidateMode.disabled,
         builder: (FormFieldState<String> field) {
           final theme = Theme.of(field.context);
           final _TextFormFieldState state = field as _TextFormFieldState;
           InputDecoration effectiveDecoration =
               (decoration ?? const InputDecoration()).applyDefaults(
                 theme.inputDecorationTheme,
               );

           void onChangedHandler(String value) {
             field.didChange(value);
             onChanged?.call(value);
           }

           final bool canShowClearSuffix =
               useClearAction && state.value?.isNotEmpty == true && !readOnly;

           final Icon clearIcon =
               (useClearAction && decoration?.suffixIcon is Icon)
               ? decoration!.suffixIcon as Icon
               : Icon(
                   CupertinoIcons.clear_thick_circled,
                   size: 18,
                   color: theme.colorScheme.onSurface.withValues(alpha: .4),
                 );

           /// Define the suffix widget depending on logic
           final Widget? suffix = switch (useClearAction) {
             true when canShowClearSuffix => GestureDetector(
               child: Icon(
                 clearIcon.icon,
                 size: clearIcon.size,
                 color: clearIcon.color ?? effectiveDecoration.suffixIconColor,
               ),
               onTap: () {
                 field.didChange('');
                 onChanged?.call('');
               },
             ),

             false => decoration?.suffixIcon,
             _ => null,
           };

           effectiveDecoration = effectiveDecoration.copyWith(
             suffixIcon: suffix,
           );

           final hadError = state.hasError || state._wasErrorBefore;
           if (hadError) {
             state._wasErrorBefore = true;
             state.validate();
           }

           final String? errorText = field.errorText;
           if (errorText != null) {
             effectiveDecoration = errorBuilder != null
                 ? effectiveDecoration.copyWith(
                     error: errorBuilder(state.context, errorText),
                   )
                 : effectiveDecoration.copyWith(errorText: errorText);
           }

           return UnmanagedRestorationScope(
             bucket: field.bucket,
             child: TextField(
               groupId: groupId,
               restorationId: restorationId,
               controller: state._effectiveController,
               focusNode: focusNode,
               decoration: effectiveDecoration,
               keyboardType: keyboardType,
               textInputAction: textInputAction,
               style: TextStyle(
                 color: enabled ?? decoration?.enabled ?? true
                     ? null
                     : theme.disabledColor,
               ).merge(style),
               strutStyle: strutStyle,
               textAlign: textAlign,
               textAlignVertical: textAlignVertical,
               textDirection: textDirection,
               textCapitalization: textCapitalization,
               autofocus: autofocus,
               statesController: statesController,
               readOnly: readOnly,
               showCursor: showCursor,
               obscuringCharacter: obscuringCharacter,
               obscureText: obscureText,
               autocorrect: autocorrect,
               smartDashesType:
                   smartDashesType ??
                   (obscureText
                       ? SmartDashesType.disabled
                       : SmartDashesType.enabled),
               smartQuotesType:
                   smartQuotesType ??
                   (obscureText
                       ? SmartQuotesType.disabled
                       : SmartQuotesType.enabled),
               enableSuggestions: enableSuggestions,
               maxLengthEnforcement: maxLengthEnforcement,
               maxLines: maxLines,
               minLines: minLines,
               expands: expands,
               maxLength: maxLength,
               onChanged: onChangedHandler,
               onTap: onTap,
               onTapAlwaysCalled: onTapAlwaysCalled,
               onTapOutside: onTapOutside,
               onTapUpOutside: onTapUpOutside,
               onEditingComplete: onEditingComplete,
               onSubmitted: onFieldSubmitted,
               inputFormatters: inputFormatters,
               enabled: enabled ?? decoration?.enabled ?? true,
               ignorePointers: ignorePointers,
               cursorWidth: cursorWidth,
               cursorHeight: cursorHeight,
               cursorRadius: cursorRadius,
               cursorColor: cursorColor,
               cursorErrorColor: cursorErrorColor,
               scrollPadding: scrollPadding,
               scrollPhysics: scrollPhysics,
               keyboardAppearance: keyboardAppearance,
               enableInteractiveSelection:
                   enableInteractiveSelection ?? (!obscureText || !readOnly),
               selectAllOnFocus: selectAllOnFocus,
               selectionControls: selectionControls,
               buildCounter: buildCounter,
               autofillHints: autofillHints,
               scrollController: scrollController,
               enableIMEPersonalizedLearning: enableIMEPersonalizedLearning,
               mouseCursor: mouseCursor,
               contextMenuBuilder: contextMenuBuilder,
               spellCheckConfiguration: spellCheckConfiguration,
               magnifierConfiguration: magnifierConfiguration,
               undoController: undoController,
               onAppPrivateCommand: onAppPrivateCommand,
               cursorOpacityAnimates: cursorOpacityAnimates,
               selectionHeightStyle:
                   selectionHeightStyle ??
                   EditableText.defaultSelectionHeightStyle,
               selectionWidthStyle:
                   selectionWidthStyle ??
                   EditableText.defaultSelectionWidthStyle,
               dragStartBehavior: dragStartBehavior,
               contentInsertionConfiguration: contentInsertionConfiguration,
               clipBehavior: clipBehavior,
               stylusHandwritingEnabled: stylusHandwritingEnabled,
               canRequestFocus: canRequestFocus,
               hintLocales: hintLocales,
             ),
           );
         },
       );

  final TextEditingController? controller;
  final Object groupId;
  final ValueChanged<String>? onChanged;

  static Widget _defaultContextMenuBuilder(
    BuildContext context,
    EditableTextState editableTextState,
  ) {
    if (defaultTargetPlatform == TargetPlatform.iOS &&
        SystemContextMenu.isSupported(context)) {
      return SystemContextMenu.editableText(
        editableTextState: editableTextState,
      );
    }
    return AdaptiveTextSelectionToolbar.editableText(
      editableTextState: editableTextState,
    );
  }

  @override
  FormFieldState<String> createState() => _TextFormFieldState();
}

class _TextFormFieldState extends FormFieldState<String> {
  RestorableTextEditingController? _controller;
  bool _wasErrorBefore = false;

  TextEditingController get _effectiveController =>
      _textFormField.controller ?? _controller!.value;

  AutoTextField get _textFormField => super.widget as AutoTextField;

  @override
  void restoreState(RestorationBucket? oldBucket, bool initialRestore) {
    super.restoreState(oldBucket, initialRestore);
    if (_controller != null) {
      _registerController();
    }
    setValue(_effectiveController.text);
  }

  void _registerController() {
    assert(_controller != null);
    registerForRestoration(_controller!, 'controller');
  }

  void _createLocalController([TextEditingValue? value]) {
    assert(_controller == null);
    _controller = value == null
        ? RestorableTextEditingController()
        : RestorableTextEditingController.fromValue(value);
    if (!restorePending) {
      _registerController();
    }
  }

  @override
  void initState() {
    super.initState();
    if (_textFormField.controller == null) {
      _createLocalController(
        widget.initialValue != null
            ? TextEditingValue(text: widget.initialValue!)
            : null,
      );
    } else {
      _textFormField.controller!.addListener(_handleControllerChanged);
    }
  }

  @override
  void didUpdateWidget(AutoTextField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_textFormField.controller != oldWidget.controller) {
      oldWidget.controller?.removeListener(_handleControllerChanged);
      _textFormField.controller?.addListener(_handleControllerChanged);

      if (oldWidget.controller != null && _textFormField.controller == null) {
        _createLocalController(oldWidget.controller!.value);
      }

      if (_textFormField.controller != null) {
        setValue(_textFormField.controller!.text);
        if (oldWidget.controller == null) {
          unregisterFromRestoration(_controller!);
          _controller!.dispose();
          _controller = null;
        }
      }
    }
  }

  @override
  void dispose() {
    _textFormField.controller?.removeListener(_handleControllerChanged);
    _controller?.dispose();
    super.dispose();
  }

  @override
  void didChange(String? value) {
    super.didChange(value);

    if (_effectiveController.text != value) {
      _effectiveController.value = TextEditingValue(text: value ?? '');
    }
  }

  @override
  void reset() {
    _effectiveController.value = TextEditingValue(
      text: widget.initialValue ?? '',
    );
    super.reset();
    _textFormField.onChanged?.call(_effectiveController.text);
  }

  void _handleControllerChanged() {
    if (_effectiveController.text != value) {
      didChange(_effectiveController.text);
    }
  }
}
