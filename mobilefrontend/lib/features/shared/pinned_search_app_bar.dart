import 'package:flutter/material.dart';
import 'package:ui_library/ui_library.dart';
import 'package:vaps_erp/core/theme/tokens/app_size.dart';
import 'package:vaps_erp/core/utils/text/text_scale.dart';
import 'package:vaps_erp/features/modules/presentation/modules_screen.dart';
import 'package:vaps_erp/features/products/presentation/products_screen.dart';
import 'package:vaps_erp/features/shared/rounded_buttons.dart';

class PinnedSearchAppBar extends StatelessWidget {
  const PinnedSearchAppBar._({
    super.key,
    required Widget Function(BuildContext, PinnedSearchAppBar) builder,
    this.controller,
    this.hintText,
    this.title,
    this.child,
    this.onChanged,
  }) : _builder = builder;

  final Widget Function(BuildContext, PinnedSearchAppBar) _builder;

  final Widget? title;
  final String? hintText;
  final TextEditingController? controller;
  final Widget? child;
  final ValueChanged<String>? onChanged;

  const factory PinnedSearchAppBar({
    Key? key,
    Widget? title,
    String? hintText,
    TextEditingController? controller,
    ValueChanged<String>? onChanged,
  }) = _PinnedSearchAppBarSimple;

  const factory PinnedSearchAppBar.withBottom({
    Key? key,
    Widget? title,
    String? hintText,
    TextEditingController? controller,
    required Widget child,
    ValueChanged<String>? onChanged,
  }) = _PinnedSearchWithBottomBar;

  @override
  Widget build(BuildContext context) => _builder(context, this);
}

class _PinnedSearchAppBarSimple extends PinnedSearchAppBar {
  const _PinnedSearchAppBarSimple({
    super.key,
    super.title,
    super.hintText,
    super.controller,
    super.onChanged,
  }) : super._(
         builder: _build,
       );

  static Widget _build(BuildContext context, PinnedSearchAppBar widget) {
    final effectiveHintText = widget.hintText ?? 'Search...';
    final scale = reducedTextScale(context);

    return SliverAppBar(
      elevation: 0,
      floating: true,
      pinned: true,
      title: widget.title,
      flexibleSpace: const AppBarBackgroud(),
      bottom: const PreferredSize(
        preferredSize: Size.fromHeight(48),
        child: Padding(
          padding: EdgeInsets.fromLTRB(16, 0, 16, 4),
          child: SearchField(),
          // child: TextField(
          //   onChanged: widget.onChanged,
          //   controller: widget.controller,
          //   decoration: InputDecoration(
          //     isDense: true,
          //     hintText: effectiveHintText,
          //     prefixIcon: const Icon(Icons.search, size: 24),
          //   ),
          // ),
        ),
      ),
    );
  }
}

class _PinnedSearchWithBottomBar extends PinnedSearchAppBar {
  const _PinnedSearchWithBottomBar({
    super.key,
    super.title,
    super.hintText,
    super.controller,
    required super.child,
    super.onChanged,
  }) : super._(
         builder: _build,
       );

  static Widget _build(BuildContext context, PinnedSearchAppBar widget) {
    final effectiveHintText = widget.hintText ?? 'Search...';
    final extraHeight = 50 * reducedTextScale(context);

    return SliverAppBar(
      elevation: 0,
      floating: true,
      pinned: true,
      leading: const BackIconButton(),
      expandedHeight: AppSize.appBarExpandedHeight + extraHeight,
      title: widget.title,
      bottom: PreferredSize(
        preferredSize: Size.fromHeight(
          AppSize.bottomPreferredHeight + extraHeight,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: TextField(
                onChanged: widget.onChanged,
                controller: widget.controller,
                decoration: InputDecoration(
                  isDense: true,
                  hintText: effectiveHintText,
                  prefixIcon: const Icon(Icons.search, size: 24),
                ),
              ),
            ),
            const SizedBox(height: 4),
            EdgeShadow(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                scrollDirection: Axis.horizontal,
                child: widget.child,
              ),
            ),
            const SizedBox(height: 4),
          ],
        ),
      ),
    );
  }
}
