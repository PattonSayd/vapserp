import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:vaps_erp/features/modules/domain/module.dart';
import 'package:vaps_erp/features/modules/presentation/expansion_submodule_tile.dart';
import 'package:vaps_erp/features/modules/presentation/modules_screen.dart';
import 'package:vaps_erp/features/products/presentation/products_screen.dart';

@RoutePage()
class SubmodulesScreen extends StatefulWidget {
  const SubmodulesScreen({super.key, required this.module});

  final Module module;

  @override
  State<SubmodulesScreen> createState() => _SubmodulesScreenState();
}

class _SubmodulesScreenState extends State<SubmodulesScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  void _openSearch(BuildContext context) {
    Navigator.of(context).push(
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 400),
        reverseTransitionDuration: const Duration(milliseconds: 250),
        pageBuilder: (_, animation, __) => const SearchSuggestionsOverlay(),
        transitionsBuilder: (_, animation, secondary, child) {
          final curvedAnimation = CurvedAnimation(
            parent: animation,
            curve: Curves.easeOutBack,
            reverseCurve: Curves.easeInCubic,
          );

          final fade = Tween<double>(
            begin: 0.0,
            end: 1.0,
          ).animate(curvedAnimation);

          return FadeTransition(opacity: fade, child: child);
        },
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor: theme.colorScheme.primary,
        onPressed: () {
          _openSearch(context);
        },
        child: const Icon(Icons.search),
      ),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            elevation: 0,
            floating: true,
            pinned: true,
            title: Text(widget.module.metadata.localize(context)),
            flexibleSpace: const AppBarBackgroud(),
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(42),
              child: Padding(
                padding: const EdgeInsets.only(left: 16, right: 16, bottom: 6),
                child: GestureDetector(
                  onTap: () {
                    _openSearch(context);
                  },
                  child: const SearchField(),
                ),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.only(top: 12),
            sliver: SliverConstrainedCrossAxis(
              maxExtent: 500,
              sliver: SliverList.separated(
                itemCount: widget.module.submenus.length,
                separatorBuilder: (context, index) =>
                    const SizedBox(height: 16),
                itemBuilder: (context, index) {
                  final module = widget.module.submenus[index];
                  return _AnimatedCategoryItem(
                    startDelayFraction: index * 0.05,
                    controller: _controller,
                    child: ExpansionSubmoduleTile(module: module),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AnimatedCategoryItem extends StatelessWidget {
  _AnimatedCategoryItem({
    required double startDelayFraction,
    required this.controller,
    required this.child,
  }) : topPaddingAnimation = Tween<double>(begin: 60.0, end: 0.0).animate(
         CurvedAnimation(
           parent: controller,
           curve: Interval(
             0.000 + startDelayFraction,
             0.400 + startDelayFraction,
             curve: Curves.ease,
           ),
         ),
       );

  final Widget child;
  final AnimationController controller;
  final Animation<double> topPaddingAnimation;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (BuildContext context, Widget? child) {
        return Padding(
          padding: EdgeInsets.only(top: topPaddingAnimation.value),
          child: child,
        );
      },
      child: child,
    );
  }
}
