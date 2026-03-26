import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:vaps_erp/core/extensions/num_extension.dart';
import 'package:vaps_erp/core/theme/tokens/app_style.dart';
import 'package:vaps_erp/features/documents/components/number_form_field.dart';
import 'package:vaps_erp/features/warehouses/domain/warehouse.dart';

class QuantityPolicyController extends ChangeNotifier {
  QuantityPolicyController({
    required num balance,
    required WarehousePolicy policy,
    num? initialCount,
    bool warnAccepted = false,
    required this.onShowWarning,
  }) : _balance = balance,
       _policy = policy,
       _count = initialCount ?? 0,
       _warnAccepted = warnAccepted;

  num _balance;
  WarehousePolicy _policy;
  num _count;
  bool _warnAccepted;
  final AsyncCallback onShowWarning;

  num get count => _count;
  num get balance => _balance;
  WarehousePolicy get policy => _policy;
  bool get warnAccepted => _warnAccepted;

  double? get hasMaxValue =>
      policy == WarehousePolicy.standart ? _balance.toDouble() : null;

  // [_policy != WarehousePolicy.standart]
  // - чтобы кнопка была активной если политика не standart
  bool get canIncrement =>
      _count < _balance || _policy != WarehousePolicy.standart;
  bool get canDecrement => _count > 0;

  bool get isOverBalance =>
      _count > _balance && _policy != WarehousePolicy.skip;

  @Deprecated(
    'Проверить использование метода syncBalanceAndCount и удалить метод [updateBalance]',
  )
  void updateBalance(num newBalance) {
    _balance = newBalance;
    _count = 0;
    _warnAccepted = false;
    notifyListeners();
  }

  void syncBalanceAndCount({required balance, num count = 0}) {
    _balance = balance;
    if (count > _balance.floor() &&
        _policy == WarehousePolicy.warnAndContinue) {
      _warnAccepted = true;
    }

    _count = count;
    notifyListeners();
  }

  void updateCount(num count) {
    _count = count;
    notifyListeners();
  }

  void updatePolicy(WarehousePolicy newPolicy) {
    _policy = newPolicy;
    notifyListeners();
  }

  Future<void> setValue(num newCount) async {
    switch (_policy) {
      case WarehousePolicy.standart:
        _count = newCount.clamp(0, _balance);
        break;

      case WarehousePolicy.continuex:
        _count = newCount;
        break;

      case WarehousePolicy.warnAndContinue:
        await _warnAndContinue(newCount);
        break;

      case WarehousePolicy.warnAndStop:
        await _warnAndStop(newCount);
        break;

      // пропуск проверки из-за бизнес-правил.
      case WarehousePolicy.skip:
        _count = newCount;
        break;
    }

    notifyListeners();
  }

  Future<void> increment() async => setValue(_count + 1);

  void decrement() {
    if (_count <= 0) return;
    final newCount = (_count - 1).clamp(0, double.infinity);
    _count = newCount;
    notifyListeners();
  }

  void reset() async {
    _warnAccepted = false;
    _count = 0;
    notifyListeners();
  }

  Future<void> _warnAndContinue(num newCount) async {
    if (newCount <= _balance.floor()) {
      _count = newCount;
      return;
    }

    if (!_warnAccepted) {
      await onShowWarning();
      _warnAccepted = true;
    }

    _count = newCount;
  }

  Future<void> _warnAndStop(num newCount) async {
    if (newCount <= _balance) {
      _count = newCount;
      return;
    }

    _count = _balance.doubleOrInt();
    await onShowWarning();
  }
}

enum QuantityCountFieldMode {
  compact,
  line,
}

class QuantityCountField extends StatefulWidget {
  const QuantityCountField({
    super.key,
    required this.controller,
    required this.onChange,
    this.allowDecimal = true,
    this.mode,
    this.decoration,
    this.readOnly = false,
    this.validator,
    this.textAlign = TextAlign.left,
  });

  const QuantityCountField.compact({
    super.key,
    required this.controller,
    required this.onChange,
    this.allowDecimal = true,
    this.readOnly = false,
  }) : mode = QuantityCountFieldMode.compact,
       decoration = null,
       textAlign = TextAlign.center,
       validator = null;

  const QuantityCountField.line({
    super.key,
    required this.controller,
    required this.onChange,
    this.allowDecimal = true,
    this.readOnly = false,
    this.validator,
  }) : mode = QuantityCountFieldMode.line,
       decoration = null,
       textAlign = TextAlign.left;

  final QuantityPolicyController controller;
  final ValueChanged<num> onChange;
  final bool allowDecimal;
  final QuantityCountFieldMode? mode;
  final InputDecoration? decoration;
  final TextAlign textAlign;
  final bool readOnly;
  final FormFieldValidator<String>? validator;

  @override
  State<QuantityCountField> createState() => _QuantityCountFieldState();
}

class _QuantityCountFieldState extends State<QuantityCountField> {
  late final TextEditingController _textController;

  @override
  void initState() {
    super.initState();
    _textController = TextEditingController(
      text: widget.controller.count.toString(),
    );

    widget.controller.addListener(_syncText);
  }

  void _syncText() {
    if (_textController.text != widget.controller.count.toString()) {
      _textController.text = widget.controller.count.toString();
    }
  }

  @override
  void dispose() {
    widget.controller.removeListener(_syncText);
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AnimatedBuilder(
      animation: widget.controller,
      builder: (context, _) {
        final isOver = widget.controller.isOverBalance;
        return NumberFormField(
          controller: _textController,
          allowDecimal: widget.allowDecimal,
          maxValue: widget.controller.hasMaxValue,
          textAlign: widget.textAlign,
          readOnly: widget.readOnly,
          validator: widget.validator,
          onChanged: (value) async {
            await widget.controller.setValue(value);
            widget.onChange(widget.controller.count);
          },
          decoration: switch (widget.mode) {
            QuantityCountFieldMode.line => InputDecoration(
              labelText: 'Quantity',
              counterText: isOver ? 'Over balance' : null,
              counterStyle: TextStyle(
                height: 1,
                color: isOver
                    ? theme.colorScheme.error
                    : theme.colorScheme.onSurface,
              ),
            ),
            QuantityCountFieldMode.compact => AppStyle.filledRoundedDecoration(
              isOver
                  ? theme.colorScheme.errorContainer
                  : theme.colorScheme.surface,
            ),
            null => widget.decoration,
          },
        );
      },
    );
  }
}
