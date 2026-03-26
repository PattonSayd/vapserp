import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueGrey),
    );

    return MaterialApp(
      title: 'Animated Search Demo',
      theme: theme,
      home: const ModulesScreen(),
    );
  }
}

class ModulesScreen extends StatelessWidget {
  const ModulesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Modules'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: GestureDetector(
              onTap: () {
                showAppSearch(
                  context: context,
                  heroTag: 'global-search',
                  suggestionsBuilder: _suggestionsBuilder,
                  resultsBuilder: _resultsBuilder,
                );
              },
              child: Hero(
                tag: 'global-search',
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: Theme.of(
                      context,
                    ).colorScheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.search, size: 26),
                      SizedBox(width: 8),
                      Text('Search'),
                    ],
                  ),
                ),
              ),
            ),
          ),
          // Expanded(
          //   child: GridView.builder(
          //     padding: const EdgeInsets.all(16),
          //     gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
          //       maxCrossAxisExtent: 200,
          //       mainAxisSpacing: 12,
          //       crossAxisSpacing: 12,
          //       childAspectRatio: 200 / 140,
          //     ),
          //     itemCount: 6,
          //     itemBuilder: (context, index) {
          //       return const ModuleCard(title: 'Stock Management');
          //     },
          //   ),
          // ),
        ],
      ),
    );
  }

  // suggestions builder
  static Widget _suggestionsBuilder(
    BuildContext context,
    SearchController ctrl,
  ) {
    final query = ctrl.query.toLowerCase();
    final all = [
      'Stock',
      'Orders',
      'Products',
      'Warehouse',
      'Price List',
      'Barcode',
    ];
    final filtered = all.where((s) => s.toLowerCase().contains(query)).toList();

    if (filtered.isEmpty && query.isEmpty) {
      return const Center(child: Text('Type to search modules'));
    }

    if (filtered.isEmpty) {
      return const Center(child: Text('No suggestions'));
    }

    return ListView.separated(
      padding: const EdgeInsets.all(8),
      itemCount: filtered.length,
      separatorBuilder: (_, __) => const Divider(height: 1),
      itemBuilder: (_, i) => ListTile(
        title: Text(filtered[i]),
        onTap: () {
          ctrl.query = filtered[i];
          ctrl.onQueryChanged?.call(filtered[i]);
          ctrl.showResults?.call();
        },
      ),
    );
  }

  // results builder
  static Widget _resultsBuilder(BuildContext context, SearchController ctrl) {
    final q = ctrl.query;
    return ListView(
      padding: const EdgeInsets.all(8),
      children: [
        ListTile(
          leading: const Icon(Icons.folder),
          title: Text('Result 1 for "$q"'),
          subtitle: const Text('Submodule A'),
          onTap: () => ctrl.closeWithResult?.call('Result1'),
        ),
        ListTile(
          leading: const Icon(Icons.folder),
          title: Text('Result 2 for "$q"'),
          subtitle: const Text('Submodule B'),
          onTap: () => ctrl.closeWithResult?.call('Result2'),
        ),
      ],
    );
  }
}

Future<T?> showAppSearch<T>({
  required BuildContext context,
  required Widget Function(BuildContext, SearchController) suggestionsBuilder,
  required Widget Function(BuildContext, SearchController) resultsBuilder,
  String hint = 'Search',
  String? heroTag,
}) {
  final controller = SearchController();
  final page = AppSearchPage(
    controller: controller,
    hint: hint,
    suggestionsBuilder: suggestionsBuilder,
    resultsBuilder: resultsBuilder,
    heroTag: heroTag,
  );

  return Navigator.of(context).push<T>(
    AppSearchRoute(page: page),
  );
}

class AppSearchRoute<T> extends PageRouteBuilder<T> {
  final Widget page;

  AppSearchRoute({required this.page})
    : super(
        opaque: false,
        barrierDismissible: true,
        barrierColor: Colors.transparent,
        pageBuilder: (context, animation, secondaryAnimation) => page,
        transitionDuration: const Duration(milliseconds: 280),
        reverseTransitionDuration: const Duration(milliseconds: 150),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          final curved = CurvedAnimation(
            parent: animation,
            curve: Curves.easeOutCubic,
          );

          final scale = Tween<double>(begin: 0.96, end: 1.0).animate(curved);
          final offset = Tween<Offset>(
            begin: const Offset(0, 0.02),
            end: Offset.zero,
          ).animate(curved);
          final fade = Tween<double>(begin: 0.0, end: 1.0).animate(curved);

          return FadeTransition(
            opacity: fade,
            child: SlideTransition(
              position: offset,
              child: ScaleTransition(scale: scale, child: child),
            ),
          );
        },
      );
}

class SearchController {
  String query = '';
  void Function(String)? onQueryChanged;
  void Function()? showResults;
  void Function()? showSuggestions;
  void Function(dynamic result)? closeWithResult;
}

class AppSearchPage extends StatefulWidget {
  final SearchController controller;
  final Widget Function(BuildContext, SearchController) suggestionsBuilder;
  final Widget Function(BuildContext, SearchController) resultsBuilder;
  final String hint;
  final String? heroTag;

  const AppSearchPage({
    super.key,
    required this.controller,
    required this.suggestionsBuilder,
    required this.resultsBuilder,
    this.hint = 'Search',
    this.heroTag,
  });

  @override
  State<AppSearchPage> createState() => _AppSearchPageState();
}

class _AppSearchPageState extends State<AppSearchPage> {
  late final TextEditingController _textController;
  late final FocusNode _focusNode;
  bool _showResults = false;

  @override
  void initState() {
    super.initState();
    _textController = TextEditingController(text: widget.controller.query);
    _focusNode = FocusNode();

    widget.controller.onQueryChanged = (q) {
      _textController.text = q;
      _textController.selection = TextSelection.collapsed(offset: q.length);
    };
    widget.controller.showResults = () => setState(() => _showResults = true);
    widget.controller.showSuggestions = () =>
        setState(() => _showResults = false);
    widget.controller.closeWithResult = (res) => Navigator.of(context).pop(res);

    WidgetsBinding.instance.addPostFrameCallback(
      (_) => _focusNode.requestFocus(),
    );
  }

  @override
  void dispose() {
    _textController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _submit() {
    widget.controller.query = _textController.text;
    widget.controller.showResults?.call();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final field = TextField(
      controller: _textController,
      focusNode: _focusNode,
      textInputAction: TextInputAction.search,
      decoration: InputDecoration(
        hintText: widget.hint,
        border: InputBorder.none,
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(
          vertical: 12,
          horizontal: 12,
        ),
      ),
      onChanged: (v) {
        widget.controller.query = v;
        widget.controller.onQueryChanged?.call(v);
        if (_showResults) setState(() => _showResults = false);
      },
      onSubmitted: (_) => _submit(),
    );

    final searchField = widget.heroTag != null
        ? Hero(
            tag: widget.heroTag!,
            flightShuttleBuilder: _heroFlightBuilder,
            child: Material(
              type: MaterialType.transparency,
              child: Container(
                decoration: BoxDecoration(
                  color: theme.colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: field,
              ),
            ),
          )
        : Container(
            decoration: BoxDecoration(
              color: theme.colorScheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(8),
            ),
            child: field,
          );

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      body: SafeArea(
        child: Column(
          children: [
            Material(
              color: theme.colorScheme.surface,
              elevation: 0,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                    Expanded(child: searchField),
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 180),
                child: _showResults
                    ? widget.resultsBuilder(context, widget.controller)
                    : widget.suggestionsBuilder(context, widget.controller),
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
    return ScaleTransition(
      scale: animation.drive(
        Tween(begin: 0.98, end: 1.0).chain(CurveTween(curve: Curves.easeOut)),
      ),
      child: Material(color: Colors.transparent, child: toContext.widget),
    );
  }
}



// class ModuleCard extends StatelessWidget {
//   final String title;
//   const ModuleCard({super.key, required this.title});

//   @override
//   Widget build(BuildContext context) {
//     final scheme = Theme.of(context).colorScheme;
//     return Card(
//       elevation: 0,
//       color: scheme.surfaceContainerHighest,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(8),
//         side: BorderSide(color: scheme.outline.withOpacity(0.6)),
//       ),
//       child: Padding(
//         padding: const EdgeInsets.all(12),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             const Icon(Icons.apartment_outlined, size: 28),
//             const SizedBox(height: 8),
//             Text(
//               title,
//               textAlign: TextAlign.center,
//               maxLines: 2,
//               overflow: TextOverflow.ellipsis,
//               style: const TextStyle(fontSize: 13),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }