import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_library/ui_library.dart';
import 'package:vaps_erp/features/documents/models/document_indexed_page.dart';
import 'package:vaps_erp/features/modules/presentation/modules_screen.dart';

class DocumentPageViews extends ConsumerStatefulWidget {
  const DocumentPageViews({
    super.key,
    required this.children,
    required this.nextPageButton,
    required this.saveButton,
  });

  final List<Widget> children;
  final Widget nextPageButton;
  final Widget saveButton;

  static DocumentPageViewState of(
    BuildContext context, {
    bool listen = false,
  }) => context.inhOf<_DocumentPageViewScope>(listen: listen).state;

  @override
  ConsumerState<DocumentPageViews> createState() => DocumentPageViewState();
}

class DocumentPageViewState extends ConsumerState<DocumentPageViews> {
  final _pageController = PageController();
  final _selectedIndex = ValueNotifier<int>(DocumentIndexedPage.header.index);

  @override
  void dispose() {
    _pageController.dispose();
    _selectedIndex.dispose();
    super.dispose();
  }

  int get selectedIndex => _selectedIndex.value;

  Future<void> goNextPage() => _pageController.nextPage(
    duration: const Duration(milliseconds: 300),
    curve: Curves.easeInOut,
  );

  Future<void> goPrevPage() => _pageController.previousPage(
    duration: const Duration(milliseconds: 300),
    curve: Curves.easeInOut,
  );

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return _DocumentPageViewScope(
      state: this,
      child: Unfocus(
        child: Scaffold(
          appBar: AppBar(
            leading: BackButton(
              onPressed: () {
                _selectedIndex.value == DocumentIndexedPage.header.index
                    ? context.pop()
                    : goPrevPage();
              },
            ),
            title: ValueListenableBuilder(
              valueListenable: _selectedIndex,
              builder: (context, value, child) {
                return Text(
                  DocumentIndexedPage.values[value].localize(context),
                ).animate().fadeIn();
              },
            ),
            flexibleSpace: const AppBarBackgroud(),
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(10),
              child: ColoredBox(
                color: theme.colorScheme.surface,
                child: Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: ValueListenableBuilder(
                    valueListenable: _selectedIndex,
                    builder: (context, value, child) {
                      return LinearProgressIndicator(value: (value + 1) / 3);
                    },
                  ),
                ),
              ),
            ),
          ),
          body: Center(
            child: WindowsConstrainedLayout(
              child: PageView(
                physics: const NeverScrollableScrollPhysics(),
                controller: _pageController,
                onPageChanged: (index) => _selectedIndex.value = index,
                children: widget.children,
              ),
            ),
          ),
          bottomNavigationBar: DecoratedBox(
            decoration: BoxDecoration(
              color: theme.colorScheme.surface,
              border: Border(
                top: BorderSide(
                  color: theme.dividerColor,
                  width: 1,
                ),
              ),
            ),
            child: SafeArea(
              top: false,
              minimum: const EdgeInsets.only(
                left: 20,
                right: 20,
                top: 8,
              ),
              child: ValueListenableBuilder<int>(
                valueListenable: _selectedIndex,
                builder: (context, page, _) {
                  return AnimatedCrossFade(
                    duration: const Duration(milliseconds: 200),
                    crossFadeState: page == DocumentIndexedPage.summary.index
                        ? CrossFadeState.showSecond
                        : CrossFadeState.showFirst,
                    firstChild: KeyedSubtree(
                      key: ValueKey(page),
                      child: widget.nextPageButton,
                    ),
                    secondChild: widget.saveButton,
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _DocumentPageViewScope extends InheritedWidget {
  const _DocumentPageViewScope({
    required super.child,
    required this.state,
  });

  final DocumentPageViewState state;

  @override
  bool updateShouldNotify(_DocumentPageViewScope oldWidget) =>
      state != oldWidget.state;
}
