import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_library/ui_library.dart';
import 'package:vaps_erp/core/extensions/date_time_extension.dart';
import 'package:vaps_erp/core/extensions/string_extension.dart';
import 'package:vaps_erp/core/extensions/widget_ref_extension.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/utils/text/text_scale.dart';
import 'package:vaps_erp/core/utils/validation/required_validator.dart';
import 'package:vaps_erp/core/utils/validation/value_validator.dart';
import 'package:vaps_erp/features/definition_cards/presentation/group_definition_view_builder.dart';
import 'package:vaps_erp/features/prices/domain/operators.dart';
import 'package:vaps_erp/features/prices/domain/price_type.dart';
import 'package:vaps_erp/features/prices/presentation/providers/prices_provider.dart';
import 'package:vaps_erp/features/products/presentation/components/product_groups_sheet.dart';
import 'package:vaps_erp/features/shared/appbar/modal_appbar.dart';
import 'package:vaps_erp/features/shared/check_circle_indocator.dart';
import 'package:vaps_erp/features/shared/controllers/enum_editing_controller.dart';
import 'package:vaps_erp/features/shared/popups/entry_popup.dart';
import 'package:vaps_erp/features/shared/paged_sliver_list_listener.dart';

import 'package:vaps_erp/features/shelves/presentation/providers/shelves_provider.dart';

// TODO changeName: PriceTypeDefinitionsScreen
@RoutePage()
class PriceDefinitionsScreen extends ConsumerStatefulWidget {
  const PriceDefinitionsScreen({super.key});

  @override
  ConsumerState<PriceDefinitionsScreen> createState() =>
      _PriceDefinitionsScreenState();
}

class _PriceDefinitionsScreenState
    extends ConsumerState<PriceDefinitionsScreen> {
  final TextEditingController _searchContorller = TextEditingController();

  @override
  void dispose() {
    super.dispose();
    _searchContorller.dispose();
  }

  static final String _routeName = 'PriceTypeDefinitionsSheet';

  @override
  Widget build(BuildContext context) {
    ref.easyListen(
      getPriceByIdProvider,
      whenData: (price) {
        if (price != null) {
          openBlurredDialog(
            context,
            routeSettings: RouteSettings(name: _routeName),
            child: _DialogFormFields(
              price: price,
            ),
          );
        }
      },
    );

    // ref.easyListen(
    //   editShelfProvider,
    //   whenData: (_) async {
    //     context.pop();
    //     if (context.mounted) {
    //       showSnackEventSuccess(
    //         context,
    //         messageText: 'Completed successfully',
    //       );
    //     }
    //   },
    // );

    return DefinitionViewBuilder<PriceType>(
      title: const Text('Price Types'),
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      searchController: _searchContorller,
      itemCountListenable: (ref) {
        return ref
            .watch(
              getPriceTypesProvider((
                query: _searchContorller.text,
                page: 0,
              )),
            )
            .whenData((data) => data.pagination.totalElements);
      },
      pageListenable: (ref, page) {
        return ref.watch(
          getPriceTypesProvider((
            page: page,
            query: _searchContorller.text,
          )),
        );
      },
      itemBuilder: (context, ref, price) {
        return _buildCardListTile(price, context);
      },
      onFabTap: () {
        openBlurredDialog(
          context,
          routeSettings: RouteSettings(name: _routeName),
          child: const _DialogFormFields(),
        );
      },
    );
  }

  Card _buildCardListTile(PriceType price, BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Card(
      clipBehavior: Clip.antiAlias,
      elevation: 0,
      margin: EdgeInsets.zero,
      child: ListTile(
        title: Text(price.name),
        onTap: () => ref.read(getShelfByIdProvider.notifier).getById(price.id),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(price.calculationType.localize(context)),
            if (price.expirationDate != null)
              Text(
                price.expirationDate!.toUiDateTime(),
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
          ],
        ),
        trailing: price.auditable.deleted
            ? Badge(
                backgroundColor: theme.colorScheme.error,
              )
            : null,
      ),
    );
  }
}

class _DialogFormFields extends ConsumerStatefulWidget {
  const _DialogFormFields({this.price});
  final PriceType? price;

  @override
  ConsumerState<_DialogFormFields> createState() => _DialogFormFieldsState();
}

class _DialogFormFieldsState extends ConsumerState<_DialogFormFields> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController = TextEditingController();
  final ValueNotifier<DateTime?> _selectedDateTime = ValueNotifier(null);
  bool _includeTaxController = false;
  late final EnumEditingController<PriceCalculationType>
  _calculationTypeController;
  final FieldOptionController _counterPriceTypeController =
      FieldOptionController();
  late final EnumEditingController<Operators> _operatorsController;
  final TextEditingController _valueController = TextEditingController();

  late final bool isEdit = widget.price != null;

  @override
  void initState() {
    super.initState();
    _calculationTypeController = EnumEditingController<PriceCalculationType>(
      initialValue:
          widget.price?.calculationType ?? PriceCalculationType.manual,

      textFormat: (value) => value.localize(context),
    );

    _operatorsController = EnumEditingController<Operators>(
      initialValue: Operators.addition,
      textFormat: (value) => value.localize(context),
    );

    _setFormValuesFromExisting();
  }

  void _setFormValuesFromExisting() {
    if (isEdit) {
      final PriceType price = widget.price!;
      _nameController.text = price.name;
      _selectedDateTime.value = price.expirationDate;
      _includeTaxController = price.includeTax;
    }
  }

  @override
  void dispose() {
    super.dispose();
    _nameController.dispose();
    _calculationTypeController.dispose();
    _operatorsController.dispose();
    _counterPriceTypeController.dispose();
    _valueController.dispose();
    _selectedDateTime.dispose();
  }

  void onCreate() {
    if (_formKey.currentState!.validate()) {
      // final request = ShelfRequest(
      //   name: _nameController.text.trim(),
      //   description: _descriptionController.text.trim().isEmpty
      //       ? null
      //       : _descriptionController.text,
      // );

      // if (isEdit) return; // TODO patch

      // ref.read(editShelfProvider.notifier).create(request);
    }
  }

  void onDelete() {
    // ref.read(editShelfProvider.notifier).delete(widget.shelf!.id);
  }

  @override
  Widget build(BuildContext context) {
    return EntryDialog(
      dialogType: !isEdit ? EntryDialogType.create : EntryDialogType.edit,
      title: !isEdit ? "New Price type" : "Edit Price type",
      onConfirm: () => !isEdit ? onCreate() : () {},
      onDismiss: () => !isEdit ? context.pop() : onDelete(),
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            _NameField(controller: _nameController),
            _ExpirationDateField(selectedDateTime: _selectedDateTime),
            const SizedBox(height: 6),
            SwitchField(
              title: const Text('Include Tax'),
              contentPadding: const EdgeInsets.only(left: 24, right: 18),
              value: _includeTaxController,
              onChanged: (val) {
                _includeTaxController = val;
              },
            ),
            const SizedBox(height: 6),
            _CalculationTypeField(
              controller: _calculationTypeController,
            ),
            ValueListenableBuilder(
              valueListenable: _calculationTypeController,
              builder: (context, value, child) {
                final isFormula =
                    _calculationTypeController.getEnum ==
                    PriceCalculationType.formula;
                return AnimatedExpanded(
                  expand: isFormula,
                  child: Column(
                    children: [
                      if (isFormula)
                        _CounterPriceTypeField(
                          controller: _counterPriceTypeController,
                        ),
                      _OperatorsField(controller: _operatorsController),
                      _ValueField(
                        controller: _valueController,
                        operatorsController: _operatorsController,
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _NameField extends StatelessWidget {
  const _NameField({
    required this.controller,
  });

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 6, 20, 8),
      child: LabeledField(
        label: 'Name',
        child: AutoTextField(
          controller: controller,
          useClearAction: true,
          decoration: const InputDecoration(
            hintText: 'Enter name',
          ),
          validator: ValueValidator.combine([
            RequiredValidator.localized(context),
          ]),
        ),
      ),
    );
  }
}

class _ExpirationDateField extends StatelessWidget {
  const _ExpirationDateField({
    required this.selectedDateTime,
  });

  /// Хранит выбранную дату и время
  final ValueNotifier<DateTime?> selectedDateTime;

  /// Текущий день без времени (чтобы сравнивать только по дате)
  DateTime get _today {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day);
  }

  /// Определяем стартовую дату для календаря:
  /// если ранее выбранная дата в прошлом → возвращаем сегодня,
  /// иначе — её.
  DateTime _initialDate(DateTime? previous) {
    if (previous == null) return _today;
    final normalized = DateTime(previous.year, previous.month, previous.day);
    return normalized.isBefore(_today) ? _today : normalized;
  }

  /// Запрещаем выбор дней в прошлом
  bool _isDateSelectable(DateTime day) =>
      !DateTime(day.year, day.month, day.day).isBefore(_today);

  /// Стартовое время для выбора:
  /// - для сегодняшнего дня → текущее время + 2 минуты
  /// - для будущего дня → фиксированное 09:00
  TimeOfDay _initialTime(DateTime pickedDate) {
    final now = DateTime.now();
    final selectedDay = DateTime(
      pickedDate.year,
      pickedDate.month,
      pickedDate.day,
    );
    final isToday = selectedDay == _today;

    if (isToday) {
      final nextMinute = now.add(const Duration(minutes: 2));
      return TimeOfDay(hour: nextMinute.hour, minute: nextMinute.minute);
    }
    return const TimeOfDay(hour: 9, minute: 0);
  }

  /// Проверяем, что выбранное время не находится в прошлом
  bool _isTimeValid(TimeOfDay time, DateTime date) {
    final now = DateTime.now();
    final selectedDateTime = DateTime(
      date.year,
      date.month,
      date.day,
      time.hour,
      time.minute,
    );
    return !selectedDateTime.isBefore(now);
  }

  /// Основной метод выбора даты и времени.
  /// 1. Открывает календарь
  /// 2. Проверяет, что дата не в прошлом
  /// 3. Открывает выбор времени
  /// 4. Если время в прошлом → предлагает повторить
  Future<DateTime?> _pickDateTime(
    BuildContext context,
    DateTime? previous,
  ) async {
    final pickedDate = await openDatePicker(
      context: context,
      locale: Localizations.localeOf(context),
      useRootNavigator: false,
      initialDate: _initialDate(previous),
      firstDate: _today,
      lastDate: DateTime(2050),
      selectableDayPredicate: _isDateSelectable,
      currentDate: previous,
    );

    if (pickedDate == null) return null;

    TimeOfDay? pickedTime;
    while (true) {
      if (!context.mounted) return null;

      final selectedTime = await openTimePicker(
        context: context,
        useRootNavigator: false,
        initialTime: pickedTime ?? _initialTime(pickedDate),
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: true),
          child: child!,
        ),
      );

      // Пользователь отменил выбор
      if (selectedTime == null) return null;

      // Проверка времени
      if (_isTimeValid(selectedTime, pickedDate)) {
        pickedTime = selectedTime;
        break;
      }

      if (!context.mounted) return null;

      // Время в прошлом показываем диалог
      final retry = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Error'),
          content: const Text('You cannot select a time in the past.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text('Retry'),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Cancel'),
            ),
          ],
        ),
      );

      // Если юзер выбрал "Cancel"
      if (retry != true) return null;
    }

    return DateTime(
      pickedDate.year,
      pickedDate.month,
      pickedDate.day,
      pickedTime.hour,
      pickedTime.minute,
    );
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 6, 20, 8),
      child: LabeledField(
        label: 'Expiration Date',
        child: ValueListenableBuilder(
          valueListenable: selectedDateTime,
          builder: (context, dateTime, child) {
            return DateTimeField(
              hasValue: dateTime != null,
              onTap: () async {
                final finalDateTime = await _pickDateTime(
                  context,
                  selectedDateTime.value,
                );

                if (finalDateTime != null) {
                  selectedDateTime.value = finalDateTime;
                  debugPrint('Финальная дата и время: $finalDateTime');
                }
              },
              children: [
                DateTimeChip(
                  text: dateTime?.toUiDate(),
                ),
                const SizedBox(width: 8),
                DateTimeChip(
                  text: dateTime?.toUiTime(),
                  backgroundColor: theme.colorScheme.secondaryContainer,
                  foregroundColor: theme.colorScheme.onSecondaryContainer,
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class DateTimeField extends StatelessWidget {
  const DateTimeField({
    super.key,
    this.onTap,
    required this.hasValue,
    required this.children,
  });

  final VoidCallback? onTap;
  final bool hasValue;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        height: 58 * clampedTextScale(context),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: theme.colorScheme.surfaceBright,
            border: Border.all(
              color: theme.colorScheme.outline,
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                if (hasValue)
                  ...children
                else
                  Text(
                    'Enter date and time',
                    style: theme.inputDecorationTheme.hintStyle,
                  ),
                const Spacer(),
                const Icon(Icons.calendar_today, size: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class DateTimeChip extends StatelessWidget {
  const DateTimeChip({
    super.key,
    this.text,
    this.backgroundColor,
    this.foregroundColor,
  });

  final String? text;
  final Color? backgroundColor;
  final Color? foregroundColor;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final Color effectiveBgColor =
        backgroundColor ?? theme.colorScheme.primaryContainer;
    final Color effectivetextColor =
        foregroundColor ?? theme.colorScheme.onPrimaryContainer;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: effectiveBgColor,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        text ?? '--/--/----',
        style: TextStyle(
          fontSize: 16,
          color: effectivetextColor,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

class SwitchField extends StatefulWidget {
  const SwitchField({
    required this.value,
    required this.onChanged,
    required this.title,
    this.contentPadding = _defaultPadding,
    super.key,
  });

  final bool value;
  final ValueChanged<bool> onChanged;
  final Widget title;
  final EdgeInsetsGeometry contentPadding;

  static const _defaultPadding = EdgeInsets.only(left: 16, right: 18);

  @override
  State<SwitchField> createState() => _SwitchFieldState();
}

class _SwitchFieldState extends State<SwitchField> {
  late bool isEnabled;

  @override
  void initState() {
    super.initState();
    isEnabled = widget.value;
  }

  @override
  Widget build(BuildContext context) {
    return SwitchListTile(
      contentPadding: widget.contentPadding,
      title: widget.title,
      value: isEnabled,
      onChanged: (bool value) {
        setState(() => isEnabled = value);
        widget.onChanged(value);
      },
    );
  }
}

class _CalculationTypeField extends ConsumerWidget {
  const _CalculationTypeField({
    required this.controller,
  });

  final EnumEditingController<PriceCalculationType> controller;

  void onSelection(BuildContext context) async {}

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.easyListen(
      isPriceTypeExistsProvider,
      whenData: (isExist) {
        openModalSelection<PriceCalculationType>(
          context: context,
          isScrollControlled: true,
          builder: (context) => Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ModalAppBar(
                title: 'Select Calculation type',
                onClose: () => context.pop(),
              ),
              const Divider(height: 0),
              Flexible(
                child: ListView.separated(
                  padding: EdgeInsets.only(
                    bottom: MediaQuery.viewPaddingOf(context).bottom,
                  ),
                  itemCount: PriceCalculationType.values.length,
                  shrinkWrap: true,
                  separatorBuilder: (_, __) => const Divider(height: 0),
                  itemBuilder: (context, index) {
                    final item = PriceCalculationType.values[index];
                    final name = item.localize(context);
                    final isDisabled =
                        isExist == false &&
                        item == PriceCalculationType.formula;
                    return ListTile(
                      enabled: !isDisabled,
                      title: Text(name),
                      trailing: CheckCircleIndicator(
                        isSelected: controller.text == name,
                      ),
                      onTap: () {
                        context.pop(item);
                      },
                    );
                  },
                ),
              ),
            ],
          ),

          onSelection: (selected) => controller.setEnum = selected,
        );
      },
    );
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 6, 20, 8),
      child: LabeledField(
        label: 'Select Calculation type',
        child: GestureDetector(
          onTap: () =>
              ref.read(isPriceTypeExistsProvider.notifier).getPriceTypes(),
          child: AutoTextField(
            controller: controller,
            ignorePointers: true,
            decoration: const InputDecoration(
              hintText: 'Calculation type',
              suffixIcon: Icon(Icons.arrow_drop_down),
            ),
          ),
        ),
      ),
    );
  }
}

class _CounterPriceTypeField extends ConsumerWidget {
  const _CounterPriceTypeField({required this.controller});

  final FieldOptionController controller;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 6, 20, 8),
      child: LabeledField(
        label: 'Counter price type',
        child: GestureDetector(
          onTap: () => openModalSelection<NameRef>(
            selectionDelay: const Duration(milliseconds: 300),
            context: context,
            onSelection: (value) => controller.state = value,
            isScrollControlled: true,
            routeName: 'PriceTypesSheet',
            builder: _buildModal,
          ),
          child: AutoTextField(
            controller: controller,
            ignorePointers: true,
            validator: ValueValidator.combine([
              RequiredValidator.localized(context),
            ]),
            decoration: const InputDecoration(
              hintText: 'Select price type',
              suffixIcon: Icon(Icons.arrow_drop_down),
            ),
          ),
        ),
      ),
    );
  }

  // void _openModal(BuildContext context, WidgetRef ref) {
  //   ref
  //       .watch(
  //         getPriceTypesExcludeSelfProvider(
  //           (page: 0, query: '', id: null),
  //         ),
  //       )
  //       .whenData((data) {
  //         return data.pagination.totalElements;
  //       });

  // }

  Widget _buildModal(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return SearchableSheetBuilder(
      contentBuilder: (query) => PagedListBuilderListener<PriceType>(
        itemCountListenable: (ref) {
          /// TODO getPriceTypesExcludeSelfProvider
          /// getPriceTypesExcludeSelfProvider(
          // (
          //     page: page,
          //     query: query,
          //     id: null,
          //   ),
          // ),
          return ref
              .watch(
                getPriceTypesProvider((
                  page: 0,
                  query: query,
                )),
              )
              .whenData(
                (data) => data.pagination.totalElements,
              );
        },
        pageListenable: (ref, page) {
          return ref.watch(
            getPriceTypesProvider(
              (
                page: page,
                query: query,
              ),
            ),
          );
        },
        itemBuilder: (context, ref, price) {
          return ListTile(
            title: Text(price.name),
            // subtitle: Text(price),
            trailing: CheckCircleIndicator(
              isSelected: controller.text == price.name,
            ),
            onTap: () {
              context.pop(NameRef(id: price.id, name: price.name));
            },
          );
        },
        separatorBuilder: (_, __) => const Divider(height: 0),
        paginationLoading: () => SizedBox(
          height: 40,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: theme.colorScheme.surface,
            ),
          ),
        ),
        error: (e, st) => SliverFillRemaining(
          child: Center(
            child: Text('Error: $e'),
          ),
        ),
        loading: () {
          return const SliverFillRemaining(
            child: Center(
              child: BlinkingLoading(),
            ),
          );
        },
      ),
    );
  }
}

class _OperatorsField extends StatelessWidget {
  const _OperatorsField({
    required this.controller,
  });

  final EnumEditingController<Operators> controller;

  void onSelection(BuildContext context) async {
    openModalSelection<Operators>(
      context: context,
      isScrollControlled: true,
      builder: (context) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ModalAppBar(
            title: 'Operators',
            onClose: () => context.pop(),
          ),
          const Divider(height: 0),
          Flexible(
            child: ListView.separated(
              padding: EdgeInsets.only(
                bottom: MediaQuery.viewPaddingOf(context).bottom,
              ),
              itemCount: Operators.values.length,
              shrinkWrap: true,
              separatorBuilder: (_, __) => const Divider(height: 0),
              itemBuilder: (context, index) {
                final item = Operators.values[index];
                final name = item.name.capitalize();
                return ListTile(
                  title: Text(name),
                  trailing: CheckCircleIndicator(
                    isSelected: controller.text == name,
                  ),
                  onTap: () {
                    context.pop(item);
                  },
                );
              },
            ),
          ),
        ],
      ),

      onSelection: (selected) => controller.setEnum = selected,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 6, 20, 8),
      child: LabeledField(
        label: 'Select Operator',
        child: GestureDetector(
          onTap: () => onSelection(context),
          child: AutoTextField(
            controller: controller,
            ignorePointers: true,
            validator: ValueValidator.combine([
              RequiredValidator.localized(context),
            ]),
            decoration: const InputDecoration(
              hintText: 'operator',
              suffixIcon: Icon(Icons.arrow_drop_down),
            ),
          ),
        ),
      ),
    );
  }
}

class _ValueField extends StatelessWidget {
  const _ValueField({
    required this.controller,
    required this.operatorsController,
  });

  final TextEditingController controller;
  final EnumEditingController<Operators> operatorsController;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 6, 20, 8),
      child: LabeledField(
        label: 'Value',
        child: ValueListenableBuilder(
          valueListenable: operatorsController,
          builder: (context, value, child) {
            return AutoTextField(
              controller: controller,
              // floatingError: false,
              useClearAction: true,
              inputFormatters: [decimalFormatter4Digits],
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                hintText: 'Enter value',
              ),
              validator: ValueValidator.combine([
                RequiredValidator.localized(context),
                _DivisionByZeroValidator.localized(
                  context,
                  () => operatorsController.getEnum!,
                ),
              ]),
            );
          },
        ),
      ),
    );
  }
}

class _DivisionByZeroValidator implements FieldValidator {
  final ValueGetter<Operators> operatorGetter;
  final String divisionByZeroMsg;
  final String multiplicationByZeroMsg;

  _DivisionByZeroValidator({
    required this.operatorGetter,
    required this.divisionByZeroMsg,
    required this.multiplicationByZeroMsg,
  });

  @override
  String? validate(String? value) {
    if (value == null || value.isEmpty) return null;

    final op = operatorGetter();
    if (op == Operators.division || op == Operators.multiplication) {
      final number = double.tryParse(value.replaceAll(',', '.'));
      if (number == 0) {
        return op == Operators.division
            ? divisionByZeroMsg
            : multiplicationByZeroMsg;
      }
    }

    return null;
  }

  factory _DivisionByZeroValidator.localized(
    BuildContext context,
    ValueGetter<Operators> operatorGetter,
  ) {
    return _DivisionByZeroValidator(
      operatorGetter: operatorGetter,
      divisionByZeroMsg: 'Cannot divide by 0',
      multiplicationByZeroMsg: 'Cannot multiply by 0',
    );
  }
}
