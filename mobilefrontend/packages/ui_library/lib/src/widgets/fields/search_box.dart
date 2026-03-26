import 'dart:async';

import 'package:flutter/material.dart';

typedef SearchBoxBuilder = Widget Function(BuildContext, SearchBoxController);

class _DefaultHeroTag {
  const _DefaultHeroTag();
  @override
  String toString() => '<default SearchBox tag>';
}

// SearchBox is a widget that provides a search interface with suggestions and results.
class SearchBox extends StatefulWidget {
  const SearchBox({
    super.key,
    required this.builder,
    this.searchController,
    required this.suggestionsBuilder,
    required this.resultsBuilder,
    this.hint,
    this.heroTag = const _DefaultHeroTag(),
    this.leading,
    this.trailing,
  });

  final SearchBoxBuilder builder;
  final SearchBoxController? searchController;
  final SearchBoxBuilder suggestionsBuilder;
  final SearchBoxBuilder resultsBuilder;
  final String? hint;
  final Object? heroTag;
  final Widget? leading;
  final Widget Function(VoidCallback cleanAndClose)? trailing;

  @override
  State<SearchBox> createState() => _SearchBoxState();
}

class _SearchBoxState extends State<SearchBox> {
  SearchBoxController get _searchController =>
      (widget.searchController ?? SearchBoxController());

  @override
  Widget build(BuildContext context) {
    Widget result = widget.builder(context, _searchController);

    if (widget.heroTag != null) {
      result = Hero(tag: widget.heroTag!, child: result);
    }

    return GestureDetector(
      onTap: _openView,
      child: result,
    );
  }

  void _openView() {
    final navigator = Navigator.of(context);

    final page = _SearchBoxBar(
      key: widget.key,
      controller: _searchController,
      hint: widget.hint,
      suggestionsBuilder: widget.suggestionsBuilder,
      resultsBuilder: widget.resultsBuilder,
      heroTag: widget.heroTag,
      leading: widget.leading,
      trailing: widget.trailing,
    );

    navigator.push(SearchBoxRoute(page: page));
  }
}

class SearchBoxController extends TextEditingController {
  bool _isResultShown = false;
  void Function(dynamic)? _onResult;

  bool get isResultShown => _isResultShown;

  void showSuggestions() {
    if (_isResultShown) {
      _isResultShown = false;
      notifyListeners();
    }
  }

  void showResults() {
    if (!_isResultShown) {
      _isResultShown = true;
      notifyListeners();
    }
  }

  void closeWithResult(dynamic result) {
    _onResult?.call(result);
  }

  void setResultCallback(void Function(dynamic)? callback) {
    _onResult = callback;
  }
}

class SearchBoxRoute<T> extends PageRouteBuilder<T> {
  final Widget page;

  SearchBoxRoute({required this.page})
    : super(
        opaque: false,
        barrierDismissible: true,
        barrierColor: Colors.transparent,
        pageBuilder: (context, animation, secondaryAnimation) => page,
        transitionDuration: const Duration(milliseconds: 280),
        reverseTransitionDuration: const Duration(milliseconds: 180),
        settings: const RouteSettings(name: 'SearchBoxRoute'),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          final curvedAnimation = CurvedAnimation(
            parent: animation,
            curve: Curves.easeOutCubic,
          );
          return AnimatedBuilder(
            animation: curvedAnimation,
            builder: (context, child) {
              final value = curvedAnimation.value;
              return Transform(
                transform: Matrix4.identity()
                  ..scaleByDouble(
                    0.96 + (0.04 * value),
                    0.96 + (0.04 * value),
                    1.0,
                    1.0,
                  )
                  ..translateByDouble(
                    0.0,
                    0.02 * (1 - value) * MediaQuery.sizeOf(context).height,
                    0.0,
                    1.0,
                  ),
                alignment: Alignment.center,
                child: Opacity(
                  opacity: value,
                  child: child,
                ),
              );
            },
            child: child,
          );
        },
      );
}

class _SearchBoxBar extends StatefulWidget {
  final SearchBoxController controller;
  final SearchBoxBuilder suggestionsBuilder;
  final SearchBoxBuilder resultsBuilder;
  final String? hint;
  final Object? heroTag;
  final Widget? leading;
  final Widget Function(VoidCallback cleanAndClose)? trailing;

  const _SearchBoxBar({
    super.key,
    required this.controller,
    required this.suggestionsBuilder,
    required this.resultsBuilder,
    this.hint,
    this.heroTag,
    this.leading,
    this.trailing,
  });

  @override
  State<_SearchBoxBar> createState() => _SearchBoxBarState();
}

class _SearchBoxBarState extends State<_SearchBoxBar> {
  late final FocusNode _focusNode;
  Timer? _focusTimer;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
    _scheduleFocus();
  }

  void _scheduleFocus() {
    // Оптимизированная задержка фокуса
    _focusTimer = Timer(const Duration(milliseconds: 280), () {
      if (mounted && _focusNode.canRequestFocus) {
        _focusNode.requestFocus();
      }
    });
  }

  @override
  void dispose() {
    _focusTimer?.cancel();
    _focusNode.dispose();
    super.dispose();
  }

  void _onSubmit() {
    final text = widget.controller.text;
    if (text.trim().isNotEmpty) {
      widget.controller.showResults();
    }
  }

  void _onQueryChanged(String query) {
    if (widget.controller.isResultShown) {
      widget.controller.showSuggestions();
    }
  }

  void _onClosePressed() {
    if (widget.controller.text.isNotEmpty) {
      widget.controller.clear();
    } else {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    Widget searchField = TextField(
      controller: widget.controller,
      focusNode: _focusNode,
      textInputAction: TextInputAction.search,
      autofocus: false,
      decoration: InputDecoration(
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: theme.colorScheme.outline),
        ),
        hintText: widget.hint,
        isDense: true,
      ),
      onChanged: _onQueryChanged,
      onSubmitted: (_) => _onSubmit(),
    );
    searchField = widget.heroTag != null
        ? Hero(
            tag: widget.heroTag!,
            flightShuttleBuilder: _heroFlightBuilder,
            child: Material(
              type: MaterialType.transparency,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: theme.colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: searchField,
              ),
            ),
          )
        : DecoratedBox(
            decoration: BoxDecoration(
              color: theme.colorScheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(8),
            ),
            child: searchField,
          );

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: Column(
          children: [
            Material(
              color: theme.colorScheme.surface,
              elevation: 0,
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Row(
                  children: [
                    ?widget.leading,
                    const SizedBox(width: 8),
                    Expanded(child: searchField),
                    const SizedBox(width: 8),
                    if (widget.trailing != null)
                      widget.trailing!(() {
                        _onClosePressed();
                      }),
                  ],
                ),
              ),
            ),
            Expanded(
              child: ListenableBuilder(
                listenable: widget.controller,
                builder: (context, child) {
                  return AnimatedSwitcher(
                    duration: const Duration(milliseconds: 200),
                    transitionBuilder: (child, animation) {
                      return FadeTransition(
                        opacity: animation,
                        child: SlideTransition(
                          position: Tween<Offset>(
                            begin: const Offset(0, 0.1),
                            end: Offset.zero,
                          ).animate(animation),
                          child: child,
                        ),
                      );
                    },
                    child: widget.controller.isResultShown
                        ? widget.resultsBuilder(context, widget.controller)
                        : widget.suggestionsBuilder(context, widget.controller),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _heroFlightBuilder(
    BuildContext flightContext,
    Animation<double> animation,
    HeroFlightDirection flightDirection,
    BuildContext fromContext,
    BuildContext toContext,
  ) {
    final scale = Tween<double>(begin: 0.98, end: 1.0).animate(
      CurvedAnimation(
        parent: animation,
        curve: const Interval(0.0, 0.8, curve: Curves.easeOutCubic),
      ),
    );

    return ScaleTransition(
      scale: scale,
      child: Material(
        color: Colors.transparent,
        child: toContext.widget,
      ),
    );
  }
}

// SearchBoxPlaceholder is a simple widget that displays a placeholder for the search box.
class SearchBoxPlaceholder extends StatelessWidget {
  const SearchBoxPlaceholder({
    super.key,
    this.hint = 'Search...',
    this.leading,
    this.hintSize = 16,
  });

  final String hint;
  final Widget? leading;
  final double hintSize;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: scheme.surfaceBright,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: scheme.outline),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            leading ??
                Icon(
                  Icons.search,
                  size: 26,
                  color: scheme.onSurface,
                ),
            const SizedBox(width: 8),
            Text(
              hint,
              style: TextStyle(
                fontSize: hintSize,
                color: scheme.onSurface.withValues(alpha: .6),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
