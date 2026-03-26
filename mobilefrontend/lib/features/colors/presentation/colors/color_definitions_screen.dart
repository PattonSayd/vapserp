import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_library/ui_library.dart';
import 'package:vaps_erp/core/extensions/widget_ref_extension.dart';
import 'package:vaps_erp/core/utils/text/text_scale.dart';
import 'package:vaps_erp/core/utils/validation/required_validator.dart';
import 'package:vaps_erp/core/utils/validation/value_validator.dart';
import 'package:vaps_erp/features/colors/data/dtos/color_request.dart';
import 'package:vaps_erp/features/colors/domain/color_entity.dart';

import 'package:vaps_erp/features/colors/presentation/colors/color_provider.dart';
import 'package:vaps_erp/features/definition_cards/presentation/group_definition_view_builder.dart';
import 'package:vaps_erp/features/shared/color_picker_field.dart';
import 'package:vaps_erp/features/shared/controllers/enum_editing_controller.dart';
import 'package:vaps_erp/features/shared/popups/entry_popup.dart';
import 'package:vaps_erp/features/shared/show_snack_event.dart';

@RoutePage()
class ColorDefinitionsScreen extends ConsumerStatefulWidget {
  const ColorDefinitionsScreen({super.key});

  @override
  ConsumerState<ColorDefinitionsScreen> createState() =>
      _ColorDefinitionsScreenState();
}

class _ColorDefinitionsScreenState
    extends ConsumerState<ColorDefinitionsScreen> {
  final TextEditingController _searchContorller = TextEditingController();
  static final String _routeName = 'ColorsDefinitionRoute';

  @override
  void dispose() {
    super.dispose();
    _searchContorller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ref.easyListen(
      colorMutationProvider,
      whenData: (_) async {
        context.pop();
        if (context.mounted) {
          openSnackEventSuccess(
            context,
            messageText: 'Completed successfully',
          );
        }
      },
    );

    return DefinitionViewBuilder<ColorEntity>(
      title: const Text('Colors'),
      searchController: _searchContorller,
      itemCountListenable: (ref) {
        return ref
            .watch(
              getColorsProvider((
                page: 0,
                query: _searchContorller.text,
              )),
            )
            .whenData((data) => data.pagination.totalElements);
      },
      pageListenable: (ref, page) {
        return ref.watch(
          getColorsProvider((
            page: page,
            query: _searchContorller.text,
          )),
        );
      },
      itemBuilder: (context, ref, colorEntity) {
        return Card(
          clipBehavior: Clip.antiAlias,
          elevation: 0,
          margin: EdgeInsets.zero,
          child: ListTile(
            minTileHeight: 66,
            leading: HexColorIndicator(hexCode: colorEntity.hexCode),
            subtitle: colorEntity.hasHexCode
                ? Text(colorEntity.hexCode!)
                : null,
            onTap: () {
              openBlurredDialog(
                context,
                routeSettings: RouteSettings(
                  name: _routeName,
                ),
                child: _ColorEntryForm(colorEntity: colorEntity),
              );
            },

            title: Text(colorEntity.name),
          ),
        );
      },
      onFabTap: () => openBlurredDialog(
        context,
        routeSettings: RouteSettings(name: _routeName),
        child: const _ColorEntryForm(),
      ),
    );
  }
}

class _ColorEntryForm extends ConsumerStatefulWidget {
  final ColorEntity? colorEntity;

  const _ColorEntryForm({this.colorEntity});

  @override
  ConsumerState<_ColorEntryForm> createState() => _ColorEntryFormState();
}

class _ColorEntryFormState extends ConsumerState<_ColorEntryForm> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  String? _nameController;
  final FieldOptionController _colorController = FieldOptionController();

  bool get isEditing => widget.colorEntity != null;

  ColorMutationNotifier get notifier =>
      ref.read(colorMutationProvider.notifier);

  @override
  void initState() {
    super.initState();
    if (isEditing) {
      _nameController = widget.colorEntity?.name;
      // временно присваеваем пустой String(''), так как бекенд присылает null
      // но в поле hexCode не может быть null так как мы его валидируем
      _colorController.text = widget.colorEntity!.hexCode ?? '';
    }
  }

  void _onConfirm() {
    if (_formKey.currentState?.validate() ?? false) {
      notifier.create(
        ColorRequest(
          name: _nameController!,
          hexCode: _colorController.text,
        ),
      );
    }
  }

  void _onDelete() {
    if (isEditing) {
      notifier.delete(widget.colorEntity!.id);
    } else {
      context.pop();
    }
  }

  @override
  void dispose() {
    _colorController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return EntryDialog(
      title: isEditing ? "Edit Color" : "New Color",
      onConfirm: _onConfirm,
      onDismiss: _onDelete,
      dialogType: isEditing ? EntryDialogType.edit : EntryDialogType.create,
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            // Name
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 6, 20, 8),
              child: LabeledField(
                label: 'Name',
                child: AutoTextField(
                  initialValue: _nameController,
                  decoration: const InputDecoration(
                    hintText: 'Enter color name',
                  ),
                  validator: ValueValidator.combine([
                    RequiredValidator.localized(context),
                  ]),
                  onChanged: (value) => _nameController = value,
                ),
              ),
            ),

            // Hex Code + Color Picker
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 6, 20, 8),
              child: LabeledField(
                label: 'Hex Code',
                child: Row(
                  spacing: 8,
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _colorController,
                        ignorePointers: true,
                        decoration: const InputDecoration(
                          hintText: 'Enter hex code',
                        ),
                      ),
                    ),
                    ValueListenableBuilder(
                      valueListenable: _colorController,
                      builder: (context, value, child) {
                        return GestureDetector(
                          onTap: () async {
                            final color = await openBlurredDialog<Color>(
                              context,
                              child: ColorPickerField(
                                initialColor: colorFromHex(
                                  _colorController.text,
                                  enableAlpha: false,
                                ),
                              ),
                            );
                            await Future.delayed(
                              const Duration(milliseconds: 180),
                            );
                            if (color != null) {
                              _colorController.text =
                                  '#${colorToHex(color, enableAlpha: false)}';
                            }
                          },

                          child: SizedBox.square(
                            dimension: 56 * clampedTextScale(context),
                            child: HexColorIndicator(
                              hexCode: _colorController.text,
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class HexColorIndicator extends StatelessWidget {
  const HexColorIndicator({
    super.key,
    this.dimension = 42.0,
    this.hexCode,
  });

  final double dimension;
  final String? hexCode;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    Widget? leading = switch (hexCode != null && hexCode!.isNotEmpty) {
      true => DecoratedBox(
        decoration: BoxDecoration(
          color: colorFromHex(hexCode!),
          borderRadius: BorderRadius.circular(6),
        ),
      ),

      false => DecoratedBox(
        decoration: BoxDecoration(
          color: theme.colorScheme.surfaceBright,
          borderRadius: BorderRadius.circular(6),
        ),
        child: const Icon(
          Icons.color_lens_outlined,
        ),
      ),
    };

    return SizedBox.square(
      dimension: dimension,
      child: leading,
    );
  }
}
