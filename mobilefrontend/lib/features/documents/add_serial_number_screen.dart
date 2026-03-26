import 'package:auto_route/auto_route.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:ui_library/ui_library.dart';

import 'package:vaps_erp/core/utils/text/text_scale.dart';
import 'package:vaps_erp/features/product_definitions/presentation/product_definition_screen.dart';
import 'package:vaps_erp/features/shared/appbar/modal_appbar.dart';
import 'package:vaps_erp/features/shared/controllers/enum_editing_controller.dart';
import 'package:vaps_erp/features/shared/popups/entry_popup.dart';
import 'package:vaps_erp/features/shared/show_pop_error.dart';

class AddSerialNumberScreen extends StatefulWidget {
  const AddSerialNumberScreen({
    super.key,
    required this.quantity,
    required this.initialSerialNumbers,
  });
  final int quantity;
  final List<String>? initialSerialNumbers;

  @override
  State<AddSerialNumberScreen> createState() => _AddSerialNumberScreenState();
}

class _AddSerialNumberScreenState extends State<AddSerialNumberScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _serialNumberController = TextEditingController();
  late List<String> _serialNumbers = [];
  final GlobalKey<AnimatedListState> _listKey = GlobalKey<AnimatedListState>();
  final ValueNotifier<int> _countQuantity = ValueNotifier<int>(0);

  @override
  void initState() {
    _serialNumbers = widget.initialSerialNumbers ?? [];
    _countQuantity.value = _serialNumbers.length;

    super.initState();
  }

  @override
  void dispose() {
    _serialNumberController.dispose();
    _countQuantity.dispose();
    super.dispose();
  }

  void _addSerialNumber() {
    final text = _serialNumberController.text.trim();
    if (text.isEmpty) return;

    _serialNumbers.insert(0, text);
    _listKey.currentState?.insertItem(
      0,
      duration: const Duration(milliseconds: 180),
    );
    _countQuantity.value = _serialNumbers.length;
    _serialNumberController.clear();
  }

  void _removeSerialNumber(int index) {
    final removedItem = _serialNumbers.removeAt(index);

    _listKey.currentState?.removeItem(
      index,
      (context, animation) => _buildItem(removedItem, animation, index),
      duration: const Duration(milliseconds: 180),
    );

    _countQuantity.value = _serialNumbers.length;
  }

  Widget _buildItem(String s, Animation<double> animation, int index) {
    return FadeTransition(
      opacity: animation,
      child: SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, -0.05),
          end: Offset.zero,
        ).animate(animation),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  '• $s',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => _removeSerialNumber(index),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme scheme = theme.colorScheme;

    return Unfocus(
      child: Scaffold(
        body: SafeArea(
          child: Column(
            children: [
              ModalAppBar(
                title: 'Add serial numbers',
                onClose: () => context.pop(),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
                child: LabeledField(
                  label: 'Serial Number',
                  child: Row(
                    children: [
                      Expanded(
                        child: AutoTextField(
                          controller: _serialNumberController,
                          decoration: const InputDecoration(
                            hintText: 'Add serial number',
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      SizedBox(
                        height: 48 * clampedTextScale(context),
                        child: ValueListenableBuilder<int>(
                          valueListenable: _countQuantity,
                          builder: (context, value, _) {
                            final bool isFull = value >= widget.quantity;
                            return TextButton(
                              style: FilledButton.styleFrom(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                ),
                                textStyle: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                ),
                                backgroundColor: scheme.primary,
                                foregroundColor: scheme.onPrimary,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                disabledBackgroundColor: theme.disabledColor
                                    .withValues(alpha: 0.12),
                              ),
                              onPressed: isFull ? null : _addSerialNumber,
                              child: const Icon(Icons.add),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              WindowsConstrainedLayout(
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const SizedBox(height: 8),
                      ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                        ),
                        title: Text(
                          'Quantity',
                          style: theme.textTheme.bodyLarge?.copyWith(
                            color: scheme.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        trailing: Padding(
                          padding: const EdgeInsets.only(right: 20),
                          child: ValueListenableBuilder<int>(
                            valueListenable: _countQuantity,
                            builder: (context, value, _) {
                              return Text.rich(
                                TextSpan(
                                  children: [
                                    TextSpan(
                                      text: '$value',
                                      style: theme.textTheme.titleLarge
                                          ?.copyWith(
                                            color: scheme.primary,
                                            fontWeight: FontWeight.w600,
                                          ),
                                    ),
                                    TextSpan(
                                      text: '/${widget.quantity}',
                                      style: theme.textTheme.titleMedium
                                          ?.copyWith(
                                            color: scheme.primary.withValues(
                                              alpha: 0.8,
                                            ),
                                            fontWeight: FontWeight.w500,
                                          ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 4,
                        ),
                        child: AnimatedList(
                          primary: false,
                          key: _listKey,
                          shrinkWrap: true,
                          initialItemCount: _serialNumbers.length,
                          itemBuilder: (context, index, animation) {
                            return _buildItem(
                              _serialNumbers[index],
                              animation,
                              index,
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: BottomBarButton(
          text: const Text('Done'),
          onPressed: () {
            if (widget.quantity != _countQuantity.value) {
              showPopError(context, message: 'Quantity mismatch');
              return;
            }
            context.pop(
              _serialNumbers,
              // colorCounters,
            );
          },
        ),
      ),
    );
  }
}

class SerialNumberList extends DisplayName {
  const SerialNumberList(this.serialNumbers);
  final List<String> serialNumbers;

  @override
  String get displayName => serialNumbers.length.toString();

  @override
  String toString() => 'SerialNumberList(serialNumbers: $serialNumbers)';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is SerialNumberList &&
        listEquals(other.serialNumbers, serialNumbers);
  }

  @override
  int get hashCode => serialNumbers.hashCode;
}
