import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/features/shared/rounded_buttons.dart';

class SearchableSheetBuilder extends ConsumerStatefulWidget {
  const SearchableSheetBuilder({
    super.key,
    required this.contentBuilder,
    this.bottomNavigationBar,
    this.onPaginate,
  });

  final Widget Function(String query) contentBuilder;
  final ValueChanged<String>? onPaginate;
  final Widget? bottomNavigationBar;

  @override
  ConsumerState<SearchableSheetBuilder> createState() =>
      _SearchableSliverSheetState();
}

class _SearchableSliverSheetState
    extends ConsumerState<SearchableSheetBuilder> {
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
    final theme = Theme.of(context);
    return CustomScrollView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      controller: _scrollCtrl,
      slivers: [
        SearchBarSliverSheet(
          onChanged: _onSearchChanged,
        ),
        SliverSafeArea(
          sliver: SliverPadding(
            padding: const EdgeInsets.all(12.0),
            sliver: DecoratedSliver(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: theme.colorScheme.surfaceBright,
              ),
              sliver: widget.contentBuilder(_query),
            ),
          ),
        ),
      ],
    );
  }
}

class SearchBarSliverSheet extends StatelessWidget {
  const SearchBarSliverSheet({
    super.key,
    this.onChanged,
  });

  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return SliverAppBar(
      backgroundColor: scheme.surface,
      pinned: true,
      scrolledUnderElevation: 0.2,
      surfaceTintColor: scheme.surfaceBright,
      shadowColor: scheme.shadow,
      automaticallyImplyLeading: false,
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(12),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 2),
          child: Row(
            children: [
              Expanded(
                child: CupertinoTextField(
                  onChanged: onChanged,
                  clearButtonMode: OverlayVisibilityMode.editing,
                  placeholder: 'Search',
                  padding: const EdgeInsets.all(10),
                  prefix: const Padding(
                    padding: EdgeInsets.only(left: 12),
                    child: Icon(CupertinoIcons.search, size: 20),
                  ),
                  decoration: BoxDecoration(
                    color: scheme.surfaceBright,
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
              const CloseIconButton(
                key: ValueKey('closed'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
