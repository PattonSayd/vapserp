import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:vaps_erp/features/modules/domain/module.dart';

typedef ModuleHeaderTapCallback = void Function(bool isOpened);

class ExpansionSubmoduleTile extends StatefulWidget {
  const ExpansionSubmoduleTile({
    super.key,
    required this.module,
  });

  final Module module;

  @override
  State<ExpansionSubmoduleTile> createState() => _ExpansionSubmoduleTileState();
}

class _ExpansionSubmoduleTileState extends State<ExpansionSubmoduleTile>
    with SingleTickerProviderStateMixin {
  static final Animatable<double> _easeInTween = CurveTween(
    curve: Curves.easeIn,
  );
  static const Duration _expandDuration = Duration(milliseconds: 200);

  late AnimationController _controller;
  late Animation<double> _childrenHeightFactor;
  late Animation<double> _headerChevronOpacity;
  late Animation<EdgeInsetsGeometry> _headerMargin;
  late Animation<EdgeInsetsGeometry> _childrenPadding;
  late Animation<BorderRadius?> _headerBorderRadius;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(duration: _expandDuration, vsync: this);
    _controller.addStatusListener((AnimationStatus status) {
      setState(() {});
    });

    _childrenHeightFactor = _controller.drive(_easeInTween);
    _headerChevronOpacity = _controller.drive(_easeInTween);
    _headerMargin = EdgeInsetsGeometryTween(
      begin: const EdgeInsets.fromLTRB(20, 2, 20, 2),
      end: EdgeInsets.zero,
    ).animate(_controller);
    _childrenPadding = EdgeInsetsGeometryTween(
      begin: const EdgeInsets.symmetric(horizontal: 16),
      end: EdgeInsets.zero,
    ).animate(_controller);
    _headerBorderRadius = BorderRadiusTween(
      begin: BorderRadius.circular(10),
      end: BorderRadius.zero,
    ).animate(_controller);

    _controller.value = 0.0;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleTap() {
    if (_controller.isDismissed) {
      _controller.forward();
    } else {
      _controller.reverse();
    }
  }

  Widget _buildHeaderWithChildren(BuildContext context, Widget? child) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        _ModuleHeader(
          margin: _headerMargin.value,
          borderRadius: _headerBorderRadius.value!,
          chevronOpacity: _headerChevronOpacity.value,
          module: widget.module,
          onTap: _handleTap,
        ),
        Padding(
          padding: _childrenPadding.value,
          child: ClipRect(
            child: Align(
              heightFactor: _childrenHeightFactor.value,
              child: child,
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final module = widget.module;

    return AnimatedBuilder(
      animation: _controller.view,
      builder: _buildHeaderWithChildren,
      child: _controller.isDismissed
          ? null
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              key: ValueKey<String>('${module.displayName}SubList'),
              children: [
                ...module.submenus.map(
                  (sub) {
                    return SubmoduleItem(
                      sub: sub,
                    );
                  },
                ),
                const SizedBox(height: 12),
              ],
            ),
    );
  }
}

class SubmoduleItem extends StatelessWidget {
  const SubmoduleItem({super.key, required this.sub});

  final Module sub;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final TextTheme textTheme = theme.textTheme;
    final ColorScheme colorScheme = theme.colorScheme;
    return Material(
      key: ValueKey<String>(sub.id),
      color: colorScheme.surfaceBright.withValues(alpha: 0.8),
      child: MergeSemantics(
        child: InkWell(
          onTap: () {
            context.pushRoute(
              sub.metadata.route(sub.metadata.localize(context)),
            );
          },
          child: Padding(
            padding: const EdgeInsetsDirectional.only(
              start: 32,
              top: 16,
              end: 30,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Flexible(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: <Widget>[
                          Text(
                            sub.metadata.localize(context),
                            style: textTheme.titleMedium!,
                          ),
                          Icon(
                            Icons.arrow_right_alt,
                            size: 20,
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      const Divider(
                        thickness: 1,
                        height: 1,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ModuleHeader extends StatelessWidget {
  const _ModuleHeader({
    this.margin,
    required this.borderRadius,
    required this.chevronOpacity,
    required this.module,
    this.onTap,
  });

  final EdgeInsetsGeometry? margin;
  final BorderRadiusGeometry borderRadius;
  final double chevronOpacity;
  final Module module;
  final GestureTapCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      margin: margin,
      child: Material(
        shape: RoundedRectangleBorder(borderRadius: borderRadius),
        color: theme.colorScheme.surfaceBright,
        clipBehavior: Clip.antiAlias,
        child: SizedBox(
          width: MediaQuery.of(context).size.width,
          // height: height,
          child: InkWell(
            onTap: onTap,
            child: Row(
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: SvgPicture.string(
                    module.metadata.submenuIcon,
                    width: 26,
                    height: 26,
                  ),
                ),
                Expanded(
                  child: Text(
                    module.metadata.localize(context),
                    style: theme.textTheme.titleMedium!,
                  ),
                ),
                Opacity(
                  opacity: chevronOpacity,
                  child: Padding(
                    padding: const EdgeInsetsDirectional.only(
                      start: 8,
                      end: 16,
                    ),
                    child: Icon(
                      Icons.keyboard_arrow_up,
                      color: theme.colorScheme.onSurface,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
