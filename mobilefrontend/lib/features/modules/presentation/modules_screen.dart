import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_library/ui_library.dart';
import 'package:vaps_erp/features/appearance/presentation/providers/theme_settings_provider.dart';
import 'package:vaps_erp/features/modules/domain/module.dart';
import 'package:vaps_erp/features/modules/presentation/components/modules_item_card.dart';
import 'package:vaps_erp/features/modules/presentation/providers/module_provider.dart';
import 'package:vaps_erp/features/shared/appbar/app_bar_background_painter.dart';

@RoutePage()
class ModulesScreen extends ConsumerStatefulWidget {
  const ModulesScreen({super.key});

  @override
  ConsumerState<ModulesScreen> createState() => _ModulesScreenState();
}

class _ModulesScreenState extends ConsumerState<ModulesScreen> {
  @override
  Widget build(BuildContext context) {
    final asyncModules = ref.watch(moduleProvider);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          _appBar(context),
          asyncModules.when(
            data: (data) => _cardGrid(data),
            loading: () => const SliverFillRemaining(
              hasScrollBody: false, // важно!
              child: Center(child: LoadingSpinner()),
            ),
            error: (error, stackTrace) => SliverToBoxAdapter(
              child: Center(
                child: Text('Error: $error'),
              ),
            ),
          ),
        ],
      ),
      // TODO remove it
      // floatingActionButton: IconButton.filled(
      //   style: IconButton.styleFrom(
      //     elevation: 10,
      //     fixedSize: const Size(48, 48),
      //     backgroundColor: Theme.of(context).colorScheme.surfaceBright,
      //     foregroundColor: Theme.of(context).colorScheme.scrim,
      //   ),
      //   onPressed: () {
      //     // _openSearch(context);
      //     context.router.push(const SaleWaybillDocumentsRoute());
      //   },
      //   icon: const Icon(Icons.search),
      // ),
    );
  }

  Widget _appBar(BuildContext context) {
    final isCompact = WindowSizeScope.of(context).isCompact;

    List<Widget>? action;

    if (isCompact) {
      action = [
        const Padding(
          padding: EdgeInsets.only(right: 16),
          child: Icon(Icons.notifications_none_rounded),
        ),
      ];
    } else {
      action = [
        const Padding(
          padding: EdgeInsets.only(right: 36),
          child: Icon(Icons.notifications_none_rounded),
        ),
      ];
    }

    return SliverAppBar(
      elevation: 0,
      toolbarHeight: 40,
      floating: false,
      pinned: false,
      title: const Text('Modules'),
      actions: action,
      flexibleSpace: const AppBarBackgroud(),
    );
  }

  Widget _cardGrid(List<Module> module) {
    final isCompact = WindowSizeScope.of(context).isCompact;
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      sliver: SliverLayoutBuilder(
        builder: (context, constraints) {
          if (isCompact) {
            return SliverGrid(
              delegate: SliverChildBuilderDelegate(
                childCount: module.length,
                (context, index) => ModulesItemCard(
                  module: module[index],
                ),
              ),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                mainAxisSpacing: 16,
                mainAxisExtent: 120,
              ),
            );
          } else {
            return SliverGrid(
              delegate: SliverChildBuilderDelegate(
                childCount: module.length,
                (context, index) => ModulesItemCard(
                  module: module[index],
                ),
              ),
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 200,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
                childAspectRatio: 200 / 140,
              ),
            );
          }
        },
      ),
    );
  }
}

class LoadingSpinner extends StatelessWidget {
  final Color? backgroundColor;
  final Color? spinnerColor;
  final double size;
  final double strokeWidth;

  const LoadingSpinner({
    super.key,
    this.backgroundColor, // белый с прозрачностью
    this.spinnerColor,
    this.size = 18,
    this.strokeWidth = 2.6,
  });

  @override
  Widget build(BuildContext context) {
    final shceme = Theme.of(context).colorScheme;
    final effectiveSpinnerColor = spinnerColor ?? shceme.primary;
    final effectiveBackgroundColor =
        backgroundColor ?? shceme.primary.withValues(alpha: .15);
    return CircularProgressIndicator(
      backgroundColor: effectiveBackgroundColor,
      padding: const EdgeInsets.all(12),
      strokeCap: StrokeCap.round,
      strokeWidth: strokeWidth,
      valueColor: AlwaysStoppedAnimation(effectiveSpinnerColor),
      constraints: BoxConstraints.expand(
        height: size,
        width: size,
      ),
    );
  }
}

class AppBarBackgroud extends StatelessWidget {
  const AppBarBackgroud({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      child: LayoutBuilder(
        builder: (context, constraints) {
          return CustomPaint(
            size: Size(constraints.maxWidth, constraints.maxHeight),
            painter: const AppBarBackgroundPainter(),
          );
        },
      ),
    );
  }
}

class SearchSuggestionsOverlay extends ConsumerWidget {
  const SearchSuggestionsOverlay({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ThemeData theme = Theme.of(context);
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: ref.watch(themeSettingsProvider).resolvedSystemUiOverlayStyle(),
      child: Scaffold(
        body: SafeArea(
          child: Column(
            children: [
              Row(
                children: [
                  const SizedBox(width: 4),
                  const BackButton(),
                  Expanded(
                    child: CupertinoTextField(
                      decoration: BoxDecoration(
                        color: theme.colorScheme.surfaceBright,
                        borderRadius: BorderRadius.circular(22),
                      ),
                      autofocus: true,
                      placeholder: 'Search',
                      placeholderStyle: TextStyle(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                      prefix: Padding(
                        padding: const EdgeInsets.only(left: 8),
                        child: Icon(
                          CupertinoIcons.search,
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                      onChanged: (value) {
                        debugPrint('Search: $value');
                      },
                    ),
                  ),
                  const SizedBox(width: 16),
                ],
              ),
              const Center(
                child: Text('Search'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
