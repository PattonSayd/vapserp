import 'package:ui_library/ui_library.dart';
import 'package:vaps_erp/features/shared/rounded_buttons.dart';

class SliverBarImply extends SliverMediumToolbar {
  const SliverBarImply({
    super.key,
    required super.title,
    super.leading = const BackIconButton(),
    super.actions,
    super.centerTitle,
    super.expandedHeight,
    super.expandedTitleScale,
    super.titleStyle,
    super.bottom,
  });
}
