import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_library/ui_library.dart';
import 'package:vaps_erp/features/documents/components/color_and_size_count_sheet.dart';
import 'package:vaps_erp/features/documents/count_per_warehouse/count_per_warehouse_provider.dart';
import 'package:vaps_erp/features/documents/count_per_warehouse/data/count_per_warehouse_param.dart';
import 'package:vaps_erp/features/documents/models/count_by_item.dart';
import 'package:vaps_erp/features/shared/show_loading.dart';
import 'package:vaps_erp/features/warehouses/domain/warehouse.dart';

class ColorAndSizePickerField extends ConsumerStatefulWidget {
  const ColorAndSizePickerField({
    super.key,
    this.initialValue,
    required this.onChanged,
    required this.queryParam,
    required this.unitCoefficient,
    required this.policy,
  });

  final ValueChanged<List<CountByItem>> onChanged;
  final List<CountByItem>? initialValue;
  final CountPerWarehouseParam queryParam;
  final double unitCoefficient;
  final WarehousePolicy policy;

  @override
  ConsumerState<ColorAndSizePickerField> createState() =>
      _ColorAndSizePickerFieldState();
}

class _ColorAndSizePickerFieldState
    extends ConsumerState<ColorAndSizePickerField> {
  final _fieldKey = GlobalKey<FormFieldState<List<CountByItem>?>>();
  @override
  void initState() {
    colorAndSizeListener.read();
    super.initState();
  }

  late final colorAndSizeListener = ref.listenManual(
    fireImmediately: true,
    colorSizeCountsPerWarehouseProvider(
      param: widget.queryParam,
    ),
    (prev, next) {
      prev?.whenOrNull(
        skipLoadingOnRefresh: false,
        loading: () => context.pop(),
      );
      next.whenOrNull(
        skipLoadingOnRefresh: false,
        loading: () => WidgetsBinding.instance.addPostFrameCallback((_) {
          showLoading(context);
        }),
        data: (data) async {
          final res = await openBottomSelection<List<CountByItem>?>(
            routeName: 'ColorSizePickerFieldRoute',
            context: context,
            isScrollControlled: true,
            builder: (context) => ColorAndSizeSelectionCountSheet(
              policy: widget.policy,
              initialValue: widget.initialValue,
              title: 'Select Colors and Sizes',
              data: data
                  .map((e) => e.mergeCoef(widget.unitCoefficient))
                  .toList(),
            ),
          );

          if (res != null) {
            widget.onChanged(res);
          }
        },
      );
    },
  );

  @override
  void didUpdateWidget(covariant ColorAndSizePickerField oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.initialValue != widget.initialValue) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        _fieldKey.currentState?.didChange(widget.initialValue);
      });
    }
  }

  @override
  dispose() {
    colorAndSizeListener.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return FormField<List<CountByItem>?>(
      key: _fieldKey,
      initialValue: widget.initialValue,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'This field is required';
        }
        return null;
      },
      builder: (state) {
        final value = state.value;
        return GestureDetector(
          onTap: () async {
            ref.invalidate(
              colorSizeCountsPerWarehouseProvider,
            );
          },
          child: InputDecorator(
            isEmpty: value == null || value.isEmpty,
            isFocused: false,
            decoration: InputDecoration(
              enabled: true,
              labelText: 'Color and Size',
              errorText: state.errorText,
              suffixIcon: const Icon(Icons.arrow_drop_down),
            ),
            child: Text(
              value?.isEmpty == true
                  ? ''
                  : '${value!.first.name}/${value.last.name} - ${value.first.count}',
              style: theme.textTheme.bodyLarge,
            ),
          ),
        );
      },
    );
  }
}
