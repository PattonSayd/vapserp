import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:vaps_erp/features/shared/appbar/modal_appbar.dart';

class RadioSelector<T> extends StatefulWidget {
  const RadioSelector({
    super.key,
    required this.items,
    required this.titleBuilder,
    this.initialValue,
    required this.appBarTitle,
  });

  final List<T> items;
  final T? initialValue;
  final Widget Function(T title) titleBuilder;
  final String appBarTitle;

  @override
  State<RadioSelector<T>> createState() => _RadioSelectorState<T>();
}

class _RadioSelectorState<T> extends State<RadioSelector<T>> {
  late T? _selected;

  @override
  void initState() {
    super.initState();
    _selected = widget.initialValue;
  }

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    return RadioGroup<T>(
      groupValue: _selected,
      onChanged: (T? newValue) {
        if (newValue != null) setState(() => _selected = newValue);
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ModalAppBar(title: widget.appBarTitle, onClose: () => context.pop()),
          const Divider(height: 0),
          Flexible(
            child: ListView.separated(
              padding: EdgeInsets.only(bottom: media.viewPadding.bottom),
              itemCount: widget.items.length,
              shrinkWrap: true,
              separatorBuilder: (_, __) => const Divider(height: 0),
              itemBuilder: (context, index) {
                final item = widget.items[index];
                return ListTile(
                  minVerticalPadding: 14,
                  title: widget.titleBuilder(item),
                  leading: Radio<T>(
                    value: item,
                  ),
                  onTap: () {
                    setState(() => _selected = item);
                    context.pop(item);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
