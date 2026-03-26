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
          const SizedBox(height: 16),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 200,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 200 / 140,
              ),
              itemCount: 6,
              itemBuilder: (context, index) {
                final modules = [
                  'Stock Management',
                  'Order Processing',
                  'Product Catalog',
                  'Warehouse Control',
                  'Price Management',
                  'Barcode Scanner',
                ];
                return ModuleCard(title: modules[index % modules.length]);
              },
            ),
          ),
        ],
      ),
    );
  }

  // suggestions builder with search functionality
  static Widget _suggestionsBuilder(
    BuildContext context,
    AppSearchController controller,
  ) {
    final query = controller.text.toLowerCase().trim();
    final allModules = [
      'Stock Management',
      'Order Processing',
      'Product Catalog',
      'Warehouse Control',
      'Price Management',
      'Barcode Scanner',
      'Inventory Tracking',
      'Sales Analytics',
      'Customer Management',
      'Supplier Relations',
    ];

    if (query.isEmpty) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.search, size: 64, color: Colors.grey),
            SizedBox(height: 16),
            Text(
              'Type to search modules',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      );
    }

    final filtered = allModules
        .where((module) => module.toLowerCase().contains(query))
        .toList();

    if (filtered.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.search_off, size: 64, color: Colors.grey),
            const SizedBox(height: 16),
            Text(
              'No results for "$query"',
              style: const TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 8),
            ElevatedButton.icon(
              onPressed: () {
                // Add new module functionality
                _showAddModuleDialog(context, query, controller);
              },
              icon: const Icon(Icons.add),
              label: const Text('Add as new module'),
            ),
          ],
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: filtered.length,
      separatorBuilder: (_, __) => const Divider(height: 1),
      itemBuilder: (context, index) {
        final module = filtered[index];
        return AnimatedContainer(
          duration: Duration(milliseconds: 100 + (index * 50)),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: Theme.of(context).colorScheme.primaryContainer,
              child: Icon(
                Icons.apps,
                color: Theme.of(context).colorScheme.onPrimaryContainer,
              ),
            ),
            title: Text(
              module,
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
            subtitle: Text('Module • ${_getModuleType(module)}'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              controller.text = module;
              controller.showResultsFunc();
            },
          ),
        );
      },
    );
  }

  // results builder
  static Widget _resultsBuilder(
    BuildContext context,
    AppSearchController controller,
  ) {
    final query = controller.text;
    final submodules = _getSubmodules(query);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Text(
            'Results for "$query"',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: submodules.length,
            itemBuilder: (context, index) {
              final submodule = submodules[index];
              return AnimatedContainer(
                duration: Duration(milliseconds: 100 + (index * 50)),
                child: Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Theme.of(
                        context,
                      ).colorScheme.secondaryContainer,
                      child: Icon(
                        submodule['icon'] as IconData,
                        color: Theme.of(
                          context,
                        ).colorScheme.onSecondaryContainer,
                      ),
                    ),
                    title: Text(
                      submodule['name'] as String,
                      style: const TextStyle(fontWeight: FontWeight.w500),
                    ),
                    subtitle: Text(submodule['description'] as String),
                    trailing: const Icon(Icons.open_in_new),
                    onTap: () => controller.closeWithResult(submodule['name']),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  static String _getModuleType(String module) {
    if (module.contains('Stock') || module.contains('Inventory'))
      return 'Management';
    if (module.contains('Order') || module.contains('Sales'))
      return 'Processing';
    if (module.contains('Product') || module.contains('Catalog'))
      return 'Database';
    if (module.contains('Price')) return 'Financial';
    return 'System';
  }

  static List<Map<String, dynamic>> _getSubmodules(String module) {
    final submodules = {
      'Stock Management': [
        {
          'name': 'Inventory Overview',
          'description': 'View current stock levels',
          'icon': Icons.inventory,
        },
        {
          'name': 'Stock Adjustments',
          'description': 'Adjust inventory quantities',
          'icon': Icons.edit,
        },
        {
          'name': 'Low Stock Alerts',
          'description': 'Monitor low inventory items',
          'icon': Icons.warning,
        },
        {
          'name': 'Stock Reports',
          'description': 'Generate inventory reports',
          'icon': Icons.analytics,
        },
      ],
      'Order Processing': [
        {
          'name': 'New Orders',
          'description': 'Create and manage new orders',
          'icon': Icons.add_shopping_cart,
        },
        {
          'name': 'Order History',
          'description': 'View past orders',
          'icon': Icons.history,
        },
        {
          'name': 'Order Tracking',
          'description': 'Track order status',
          'icon': Icons.local_shipping,
        },
      ],
      'Product Catalog': [
        {
          'name': 'Product List',
          'description': 'Browse all products',
          'icon': Icons.list,
        },
        {
          'name': 'Add Product',
          'description': 'Add new products',
          'icon': Icons.add_box,
        },
        {
          'name': 'Product Categories',
          'description': 'Manage product categories',
          'icon': Icons.category,
        },
      ],
    };

    return submodules[module] ??
        [
          {
            'name': 'Main Dashboard',
            'description': 'Overview and controls',
            'icon': Icons.dashboard,
          },
          {
            'name': 'Settings',
            'description': 'Configure module settings',
            'icon': Icons.settings,
          },
        ];
  }

  static void _showAddModuleDialog(
    BuildContext context,
    String moduleName,
    AppSearchController controller,
  ) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add New Module'),
        content: Text('Would you like to add "$moduleName" as a new module?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              controller.closeWithResult('Added: $moduleName');
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }
}

// Improved SearchController using Flutter's built-in patterns
class AppSearchController extends ChangeNotifier {
  final TextEditingController _textController = TextEditingController();
  bool _showResults = false;
  void Function(dynamic)? _onResult;

  AppSearchController() {
    _textController.addListener(() {
      notifyListeners();
    });
  }

  String get text => _textController.text;
  set text(String value) {
    _textController.text = value;
    _textController.selection = TextSelection.collapsed(offset: value.length);
  }

  TextEditingController get textController => _textController;
  bool get showResults => _showResults;

  void showSuggestions() {
    if (_showResults) {
      _showResults = false;
      notifyListeners();
    }
  }

  void showResultsFunc() {
    if (!_showResults) {
      _showResults = true;
      notifyListeners();
    }
  }

  void closeWithResult(dynamic result) {
    _onResult?.call(result);
  }

  void setResultCallback(void Function(dynamic)? callback) {
    _onResult = callback;
  }

  void clear() {
    _textController.clear();
    _showResults = false;
    notifyListeners();
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }
}

Future<T?> showAppSearch<T>({
  required BuildContext context,
  required Widget Function(BuildContext, AppSearchController)
  suggestionsBuilder,
  required Widget Function(BuildContext, AppSearchController) resultsBuilder,
  String hint = 'Search',
  String? heroTag,
}) {
  final controller = AppSearchController();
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
        barrierColor: Colors.black26,
        pageBuilder: (context, animation, secondaryAnimation) => page,
        transitionDuration: const Duration(milliseconds: 300),
        reverseTransitionDuration: const Duration(milliseconds: 200),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          final curved = CurvedAnimation(
            parent: animation,
            curve: Curves.easeOutCubic,
          );

          final scale = Tween<double>(begin: 0.95, end: 1.0).animate(curved);
          final offset = Tween<Offset>(
            begin: const Offset(0, -0.1),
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

class AppSearchPage extends StatefulWidget {
  final AppSearchController controller;
  final Widget Function(BuildContext, AppSearchController) suggestionsBuilder;
  final Widget Function(BuildContext, AppSearchController) resultsBuilder;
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
  late final FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();

    // Set result callback
    widget.controller.setResultCallback((result) {
      Navigator.of(context).pop(result);
    });

    // Request focus after build
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _focusNode.canRequestFocus) {
        _focusNode.requestFocus();
      }
    });
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  void _onSubmit() {
    if (widget.controller.text.trim().isNotEmpty) {
      widget.controller.showResultsFunc();
    }
  }

  void _onQueryChanged(String query) {
    // Reset to suggestions when user starts typing new query
    if (widget.controller.showResults && query != widget.controller.text) {
      widget.controller.showSuggestions();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      body: SafeArea(
        child: Column(
          children: [
            // Search Header
            Material(
              color: theme.colorScheme.surface,
              elevation: 1,
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                    const SizedBox(width: 8),
                    Expanded(child: _buildSearchField(theme)),
                    const SizedBox(width: 8),
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () {
                        if (widget.controller.text.isNotEmpty) {
                          widget.controller.clear();
                        } else {
                          Navigator.of(context).pop();
                        }
                      },
                    ),
                  ],
                ),
              ),
            ),

            // Search Content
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
                    child: widget.controller.showResults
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

  Widget _buildSearchField(ThemeData theme) {
    final searchField = TextField(
      controller: widget.controller.textController,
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
        suffixIcon: widget.controller.text.isNotEmpty
            ? IconButton(
                icon: const Icon(Icons.clear),
                onPressed: () => widget.controller.clear(),
              )
            : null,
      ),
      onChanged: _onQueryChanged,
      onSubmitted: (_) => _onSubmit(),
    );

    final container = Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(8),
      ),
      child: searchField,
    );

    return widget.heroTag != null
        ? Hero(
            tag: widget.heroTag!,
            flightShuttleBuilder: _heroFlightBuilder,
            child: Material(
              type: MaterialType.transparency,
              child: container,
            ),
          )
        : container;
  }

  Widget _heroFlightBuilder(
    BuildContext flightContext,
    Animation<double> animation,
    HeroFlightDirection flightDirection,
    BuildContext fromContext,
    BuildContext toContext,
  ) {
    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) {
        return Transform.scale(
          scale: 0.98 + (0.02 * animation.value),
          child: Material(
            color: Colors.transparent,
            child: toContext.widget,
          ),
        );
      },
    );
  }
}

class ModuleCard extends StatelessWidget {
  final String title;

  const ModuleCard({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      elevation: 0,
      color: scheme.surfaceContainerHighest,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: BorderSide(color: scheme.outline.withOpacity(0.3)),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Opened $title')),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                _getModuleIcon(title),
                size: 32,
                color: scheme.primary,
              ),
              const SizedBox(height: 8),
              Text(
                title,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  IconData _getModuleIcon(String title) {
    if (title.contains('Stock')) return Icons.inventory_2;
    if (title.contains('Order')) return Icons.shopping_cart;
    if (title.contains('Product')) return Icons.category;
    if (title.contains('Warehouse')) return Icons.warehouse;
    if (title.contains('Price')) return Icons.attach_money;
    if (title.contains('Barcode')) return Icons.qr_code_scanner;
    return Icons.apps;
  }
}
