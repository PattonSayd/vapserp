import 'package:flutter/material.dart';

class SliverMediumToolbar extends StatelessWidget {
  final Widget? leading;
  final String title;
  final double expandedHeight;
  final double expandedTitleScale;
  final bool? centerTitle;
  final TextStyle? titleStyle;
  final List<Widget>? actions;
  final bool automaticallyImplyLeading;
  final double toolbarHeight;
  final PreferredSizeWidget? bottom;

  const SliverMediumToolbar({
    super.key,
    required this.title,
    this.leading,
    this.expandedHeight = 110,
    this.expandedTitleScale = 1.25,
    this.centerTitle,
    this.titleStyle,
    this.actions,
    this.automaticallyImplyLeading = true,
    this.toolbarHeight = kToolbarHeight,
    this.bottom,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SliverAppBar(
      pinned: true,
      toolbarHeight: toolbarHeight,
      automaticallyImplyLeading: automaticallyImplyLeading,
      expandedHeight: expandedHeight,
      leading: leading,
      actions: actions,
      bottom: bottom,
      flexibleSpace: FlexibleSpaceBar(
        expandedTitleScale: expandedTitleScale,
        centerTitle: centerTitle,
        title: Text(
          title,
          style:
              titleStyle ??
              theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                height: 1.2,
              ),
          overflow: TextOverflow.fade,
          softWrap: false,
          textScaler: TextScaler.noScaling,
        ),
      ),
    );
  }
}
