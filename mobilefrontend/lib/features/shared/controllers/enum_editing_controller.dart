import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';

class EnumEditingController<T extends Enum> extends TextEditingController {
  EnumEditingController({
    T? initialValue,
    String Function(T value)? textFormat,
  }) : _textFormat = textFormat,
       _value = initialValue,
       super(
         text: initialValue != null
             ? (textFormat?.call(initialValue) ?? initialValue.name)
             : '',
       );

  T? _value;
  final String Function(T value)? _textFormat;

  T? get getEnum => _value;

  set setEnum(T? newValue) {
    _value = newValue;
    text = newValue != null
        ? (_textFormat?.call(newValue) ?? newValue.name)
        : '';
  }
}

abstract class DisplayName {
  const DisplayName();
  String get displayName;
}

class FieldOptionController extends OptionController<NameRef> {
  FieldOptionController();
  FieldOptionController.fromValue(super.value) : super.fromValue();
}

class OptionController<T extends DisplayName> extends TextEditingController {
  OptionController();

  OptionController.fromValue(
    T? value,
  ) : _value = value,
      super(text: value?.displayName);

  T? _value;

  T? get state => _value;

  set state(T? newValue) {
    if (_value == newValue) {
      return;
    }

    _value = newValue;
    text = newValue != null ? newValue.displayName : '';
  }

  void reset() {
    _value = null;
    clear();
  }

  @override
  String toString() => '${describeIdentity(this)}($value)';
}
