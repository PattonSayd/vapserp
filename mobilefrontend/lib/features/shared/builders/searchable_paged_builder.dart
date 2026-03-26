import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/features/shared/appbar/app_bar_background_painter.dart';
import 'package:vaps_erp/features/products/presentation/products_screen.dart';

class SearchablePagedBuilder extends ConsumerStatefulWidget {
  const SearchablePagedBuilder({
    super.key,
    required this.contentBuilder,
    this.bottomNavigationBar,
    this.onPaginate,
    required this.onRefresh,
    this.filters,
    required this.title,
  });

  final String title;
  final Widget Function(String query) contentBuilder;
  final ValueChanged<String>? onPaginate;
  final Widget? bottomNavigationBar;
  final Future<void> Function(String query) onRefresh;
  final List<Widget>? filters;

  @override
  ConsumerState<SearchablePagedBuilder> createState() =>
      _SearchablePagedBuilderState();
}

class _SearchablePagedBuilderState
    extends ConsumerState<SearchablePagedBuilder> {
  final ScrollController _scrollCtrl = ScrollController();
  Timer? _debounce;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _scrollCtrl.addListener(_onScroll);
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _scrollCtrl.removeListener(_onScroll);
    _scrollCtrl.dispose();
    super.dispose();
  }

  bool get _isBottom {
    if (!_scrollCtrl.hasClients) return false;
    return _scrollCtrl.position.pixels >=
        _scrollCtrl.position.maxScrollExtent - 50;
  }

  void _onScroll() {
    if (_isBottom) {
      widget.onPaginate?.call(_query);
    }
  }

  void _onSearchChanged(String value) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 350), () {
      if (!mounted) return;
      setState(() {
        _query = value.trim();
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final hasFilters = widget.filters != null && widget.filters!.isNotEmpty;
    final underELevation = hasFilters
        ? 0.0
        : theme.appBarTheme.scrolledUnderElevation;

    final appBar = SliverAppBar(
      scrolledUnderElevation: underELevation,
      floating: true,
      pinned: true,
      title: Text(
        widget.title,
        style: const TextStyle(
          fontWeight: FontWeight.w600,
        ),
      ),
      flexibleSpace: const FlexibleSpaceBar(
        background: CustomPaint(
          painter: AppBarBackgroundPainter(),
        ),
      ),
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(42),
        child: Padding(
          padding: const EdgeInsets.only(left: 16, right: 16, bottom: 6),
          child: SearchField(
            onChanged: _onSearchChanged,
            placeholder: 'Search ${widget.title.toLowerCase()}...',
          ),
        ),
      ),
    );

    late Widget body;

    if (defaultTargetPlatform == TargetPlatform.iOS ||
        defaultTargetPlatform == TargetPlatform.macOS) {
      body = CustomScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        controller: _scrollCtrl,
        slivers: [
          appBar,
          CupertinoSliverRefreshControl(
            onRefresh: () => widget.onRefresh(_query),
          ),
          if (hasFilters)
            SliverPersistentHeader(
              pinned: true,
              delegate: ChipsHeaderDelegate(
                height: 50,
                child: Material(
                  color: theme.scaffoldBackgroundColor,
                  elevation: 0,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: widget.filters!,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          widget.contentBuilder(_query),
        ],
      );
    } else {
      body = RefreshIndicator(
        onRefresh: () => widget.onRefresh(_query),
        child: CustomScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          controller: _scrollCtrl,
          slivers: [
            appBar,
            widget.contentBuilder(_query),
          ],
        ),
      );
    }

    return body;
  }
}

class ChipsHeaderDelegate extends SliverPersistentHeaderDelegate {
  ChipsHeaderDelegate({
    required this.height,
    required this.child,
  });

  final double height;
  final Widget child;

  @override
  double get minExtent => height;

  @override
  double get maxExtent => height;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return SizedBox.expand(
      child: child,
    );
  }

  @override
  bool shouldRebuild(covariant ChipsHeaderDelegate oldDelegate) {
    return oldDelegate.height != height || oldDelegate.child != child;
  }
}
