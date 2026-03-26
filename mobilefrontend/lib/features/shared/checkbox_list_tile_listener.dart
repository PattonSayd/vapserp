import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/core/utils/type_cast.dart';

class CheckboxListTileListenable extends ConsumerWidget {
  const CheckboxListTileListenable({
    super.key,
    required this.listenable,
    required this.text,
    this.onPressed,
  });

  final WidgetRefValueBuilder<bool> listenable;
  final String text;
  final ValueChanged<bool?>? onPressed;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final value = listenable(ref);

    return CheckboxListTile(
      title: Text(text),
      value: value,
      onChanged: onPressed,
      controlAffinity: ListTileControlAffinity.trailing,
    );
  }
}
