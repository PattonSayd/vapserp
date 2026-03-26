import 'dart:async';
import 'dart:math' as math;

import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_library/ui_library.dart';
import 'package:vaps_erp/features/documents/responsibility_center/responsibility_center_provider.dart';
import 'package:vaps_erp/features/modules/presentation/modules_screen.dart';
import 'package:vaps_erp/features/shared/paged_sliver_list_listener.dart';

@RoutePage()
class RespCenterScreen extends ConsumerStatefulWidget {
  const RespCenterScreen({super.key});

  @override
  ConsumerState<RespCenterScreen> createState() => _RespCenterScreenState();
}

class _RespCenterScreenState extends ConsumerState<RespCenterScreen> {
  final ScrollController _scrollCtrl = ScrollController();
  final TextEditingController _searchCtrl = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    _scrollCtrl.addListener(_onScroll);
    _searchCtrl.addListener(() {
      _onSearchChanged(_searchCtrl.text);
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _scrollCtrl.removeListener(_onScroll);
    _searchCtrl.removeListener(() {
      _onSearchChanged(_searchCtrl.text);
    });
    _scrollCtrl.dispose();
    super.dispose();
  }

  bool get _isBottom {
    if (!_scrollCtrl.hasClients) return false;
    final double maxScroll = _scrollCtrl.position.maxScrollExtent;
    final double currentScroll = _scrollCtrl.offset;
    return currentScroll >= (maxScroll * 0.9);
  }

  void _onScroll() {
    if (_isBottom) {
      ref.read(respCenterProvider(_searchCtrl.text).notifier).paginate();
    }
  }

  void _onSearchChanged(String value) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 350), () {
      _searchCtrl.text = value.trim();
    });
  }

  @override
  Widget build(BuildContext context) {
    final isKeypadOpen = MediaQuery.of(context).viewInsets.bottom > 100;

    FloatingActionButtonLocation? fabLocation() {
      if (isKeypadOpen) {
        return null;
      } else {
        return FloatingActionButtonLocation.centerFloat;
      }
    }

    return AnnotatedRegion(
      value: SystemUiOverlayStyle(
        statusBarIconBrightness: Theme.of(context).brightness == Brightness.dark
            ? Brightness.light
            : Brightness.dark,
        statusBarBrightness: Theme.of(context).brightness == Brightness.dark
            ? Brightness.dark
            : Brightness.light,
      ),
      child: Unfocus(
        child: Scaffold(
          floatingActionButton: DynamicFAB(
            isKeypadOpen: isKeypadOpen,
            isFormValid: true,
            buttonText: 'title',
            onPressedFunction: () {
              FocusScope.of(context).unfocus();
            },
          ),
          floatingActionButtonLocation: fabLocation(),
          floatingActionButtonAnimator: NoScalingAnimation(),
          body: AdaptiveRefreshIndicator(
            controller: _scrollCtrl,
            onRefresh: () async {
              final _ = await ref.refresh(
                respCenterProvider(_searchCtrl.text).future,
              );
              HapticFeedback.mediumImpact();
            },
            slivers: [
              SliverAppBar(
                pinned: true,
                floating: true,
                toolbarHeight: 40,
                title: const Text('Responsibility Centers'),
                flexibleSpace: const AppBarBackgroud(),
                bottom: PreferredSize(
                  preferredSize: const Size.fromHeight(48),
                  child: Padding(
                    padding: const EdgeInsets.all(4).copyWith(
                      left: 16,
                      right: 16,
                    ),
                    child: TextField(
                      decoration: InputDecoration(
                        isCollapsed: true,
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 7,
                          horizontal: 8,
                        ),
                        hintText: 'Поиск',
                        border: const OutlineInputBorder(
                          borderRadius: BorderRadius.all(
                            Radius.circular(20),
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Theme.of(context).scaffoldBackgroundColor,
                          ),
                          borderRadius: const BorderRadius.all(
                            Radius.circular(20),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              // SliverToBoxAdapter(
              //   child: TextButton(
              //     onPressed: () {
              //       if (_formKey.currentState?.validate() ?? false) {}
              //     },
              //     child: const Text('Send me'),
              //   ),
              // ),
              const SliverToBoxAdapter(
                child: SizedBox(height: 12),
              ),

              SliverToBoxAdapter(
                child: Container(
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.10),
                        spreadRadius: 2,
                        blurRadius: 6,
                        blurStyle: BlurStyle.normal,
                        offset: const Offset(0, 3),
                      ),
                    ],
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  margin: const EdgeInsets.symmetric(horizontal: 12),
                  padding: const EdgeInsets.fromLTRB(12, 6, 12, 20),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        AutoTextField(
                          useClearAction: true,
                          decoration: const InputDecoration(
                            contentPadding: EdgeInsets.symmetric(
                              vertical: 7,
                              horizontal: 4,
                            ),
                            labelText: 'Doc No',
                            enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(
                                color: Colors.black12,
                                width: 1, // толщина линии
                              ),
                            ),
                          ),
                        ),
                        AutoTextField(
                          decoration: const InputDecoration(
                            contentPadding: EdgeInsets.symmetric(
                              vertical: 7,
                              horizontal: 4,
                            ),
                            labelText: 'External Doc No',
                            enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(
                                color: Colors.black12,
                                width: 1, // толщина линии
                              ),
                            ),
                          ),
                        ),
                        AutoTextField(
                          decoration: const InputDecoration(
                            suffixIcon: Icon(Icons.calendar_month_outlined),
                            contentPadding: EdgeInsets.symmetric(
                              vertical: 7,
                              horizontal: 4,
                            ),
                            labelText: 'Doc Date',
                            enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(
                                color: Colors.black12,
                                width: 1, // толщина линии
                              ),
                            ),
                          ),
                        ),
                        AutoTextField(
                          decoration: const InputDecoration(
                            suffixIcon: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.close_outlined,
                                  size: 18,
                                  color: Colors.grey,
                                ),
                                SizedBox(width: 12),
                                Icon(Icons.calendar_month_outlined),
                                SizedBox(width: 12),
                              ],
                            ),
                            contentPadding: EdgeInsets.symmetric(
                              vertical: 7,
                              horizontal: 4,
                            ),
                            labelText: 'External Doc Date',
                            enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(
                                color: Colors.black12,
                                width: 1, // толщина линии
                              ),
                            ),
                          ),
                        ),
                        AutoTextField(
                          decoration: const InputDecoration(
                            contentPadding: EdgeInsets.symmetric(
                              vertical: 7,
                              horizontal: 4,
                            ),
                            suffixIcon: Icon(
                              Icons.keyboard_arrow_down_outlined,
                            ),
                            labelText: 'Warehouse',
                            enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(
                                color: Colors.black12,
                                width: 1, // толщина линии
                              ),
                            ),
                          ),
                        ),
                        AutoTextField(
                          decoration: const InputDecoration(
                            suffixIcon: Icon(
                              Icons.keyboard_arrow_down_outlined,
                            ),
                            contentPadding: EdgeInsets.symmetric(
                              vertical: 7,
                              horizontal: 4,
                            ),
                            labelText: 'Customer',
                            enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(
                                color: Colors.black12,
                                width: 1, // толщина линии
                              ),
                            ),
                          ),
                        ),
                        AutoTextField(
                          decoration: const InputDecoration(
                            suffixIcon: Icon(
                              Icons.keyboard_arrow_down_outlined,
                            ),
                            contentPadding: EdgeInsets.symmetric(
                              vertical: 7,
                              horizontal: 4,
                            ),
                            labelText: 'Batch',
                            enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(
                                color: Colors.black12,
                                width: 1, // толщина линии
                              ),
                            ),
                          ),
                        ),
                        AutoTextField(
                          decoration: const InputDecoration(
                            suffixIcon: Icon(
                              Icons.keyboard_arrow_down_outlined,
                            ),
                            contentPadding: EdgeInsets.symmetric(
                              vertical: 7,
                              horizontal: 4,
                            ),
                            labelText: 'Responsibility Center',
                            enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(
                                color: Colors.black12,
                                width: 1, // толщина линии
                              ),
                            ),
                          ),
                        ),
                        AutoTextField(
                          decoration: const InputDecoration(
                            suffixIcon: Icon(
                              Icons.keyboard_arrow_down_outlined,
                            ),
                            contentPadding: EdgeInsets.symmetric(
                              vertical: 7,
                              horizontal: 4,
                            ),
                            labelText: 'Project',
                            enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(
                                color: Colors.black12,
                                width: 1, // толщина линии
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const SliverToBoxAdapter(
                child: SizedBox(height: 40),
              ),

              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Text(
                    'Responsibility Centers List:',
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                ),
              ),

              const SliverToBoxAdapter(
                child: SizedBox(height: 6),
              ),

              SliverToBoxAdapter(
                child: PagedBuilderListener(
                  separatorBuilder: (context, index) {
                    return const SizedBox(height: 4);
                  },
                  listener: (ref) =>
                      ref.watch(respCenterProvider(_searchCtrl.text)),
                  itemBuilder: (context, item, currentIndex) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Card(
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(22),
                        ),
                        child: ListTile(
                          leading: CircleAvatar(
                            child: Text('${currentIndex + 1}'),
                          ),
                          title: Text(item.name),
                          subtitle: const Text('Подзаголовок / описание'),
                          trailing: const Icon(Icons.chevron_right),
                          onTap: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('Нажал: ${item.name}')),
                            );
                          },
                        ),
                      ),
                    );
                  },
                ),
              ),
              // SearchablePagedBuilder(
              //   onPaginate: () {
              //     ref.read(respCenterProvider(_query).notifier).paginate();
              //   },
              //   contentBuilder: (query) {
              //     return PagedBuilderListener(
              //       separatorBuilder: (context, index) {
              //         return const SizedBox(height: 4);
              //       },
              //       listener: () => ref.watch(respCenterProvider(_query)),
              //       itemBuilder: (context, item, currentIndex) {
              //         return Padding(
              //           padding: const EdgeInsets.symmetric(horizontal: 12),
              //           child: Card(
              //             child: ListTile(
              //               leading: CircleAvatar(
              //                 child: Text('${currentIndex + 1}'),
              //               ),
              //               title: Text(item.name),
              //               subtitle: const Text('Подзаголовок / описание'),
              //               trailing: const Icon(Icons.chevron_right),
              //               onTap: () {
              //                 ScaffoldMessenger.of(context).showSnackBar(
              //                   SnackBar(content: Text('Нажал: ${item.name}')),
              //                 );
              //               },
              //             ),
              //           ),
              //         );
              //       },
              //     );
              //   },
              // ),
            ],
          ),
        ),
      ),
    );
  }
}

class SearchablePagedBuilder extends ConsumerStatefulWidget {
  const SearchablePagedBuilder({
    super.key,
    required this.contentBuilder,
    this.onPaginate,
  });
  final Widget Function(String query) contentBuilder;
  final VoidCallback? onPaginate;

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
    final double maxScroll = _scrollCtrl.position.maxScrollExtent;
    final double currentScroll = _scrollCtrl.offset;
    return currentScroll >= (maxScroll * 0.9);
  }

  void _onScroll() {
    if (_isBottom) {
      widget.onPaginate?.call();
    }
  }

  void _onSearchChanged(String value) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 350), () {
      setState(() => _query = value.trim());
    });
  }

  @override
  Widget build(BuildContext context) {
    // return widget.contentBuilder(_query,);
    return NestedScrollView(
      controller: _scrollCtrl,
      headerSliverBuilder: (context, innerBoxIsScrolled) {
        return [
          const SliverAppBar(
            title: Text('SliverList'),
          ),
        ];
      },
      body: AdaptiveRefreshIndicator(
        onRefresh: () async {
          final _ = await ref.refresh(respCenterProvider(_query).future);
          HapticFeedback.mediumImpact();
        },
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: TextField(
                onChanged: _onSearchChanged,
                decoration: const InputDecoration(
                  labelText: 'Поиск',
                  border: OutlineInputBorder(),
                ),
              ),
            ),
          ),
          PagedBuilderListener(
            separatorBuilder: (context, index) {
              return const SizedBox(height: 4);
            },
            listener: (ref) => ref.watch(respCenterProvider(_query)),
            itemBuilder: (context, item, currentIndex) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Card(
                  child: ListTile(
                    leading: CircleAvatar(child: Text('${currentIndex + 1}')),
                    title: Text(item.name),
                    subtitle: const Text('Подзаголовок / описание'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Нажал: ${item.name}')),
                      );
                    },
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class AdaptiveRefreshIndicator extends StatelessWidget {
  const AdaptiveRefreshIndicator({
    super.key,
    required this.onRefresh,
    required this.slivers,
    this.physics,
    this.controller,
  });

  final Future<void> Function() onRefresh;
  final List<Widget> slivers;
  final ScrollPhysics? physics;
  final ScrollController? controller;

  @override
  Widget build(BuildContext context) {
    return switch (defaultTargetPlatform) {
      TargetPlatform.iOS || TargetPlatform.macOS => CustomScrollView(
        clipBehavior: Clip.antiAliasWithSaveLayer,
        physics: physics,
        scrollBehavior: const ScrollBehavior(),
        controller: controller,
        slivers: [
          CupertinoSliverRefreshControl(
            onRefresh: onRefresh,
          ),
          ...slivers,
        ],
      ),
      _ => RefreshIndicator(
        onRefresh: onRefresh,
        // color: Palette.darkBlue,
        strokeWidth: 1.2,
        child: CustomScrollView(
          physics: physics,
          slivers: slivers,
          controller: controller,
        ),
      ),
    };
  }
}

class DynamicFAB extends StatelessWidget {
  final bool? isKeypadOpen;
  final bool? isFormValid;
  final String? buttonText;
  final Function? onPressedFunction;

  const DynamicFAB({
    super.key,
    this.isKeypadOpen,
    this.buttonText,
    this.isFormValid,
    this.onPressedFunction,
  });

  @override
  Widget build(BuildContext context) {
    if (isKeypadOpen!) {
      return Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Theme.of(context).colorScheme.surface,
              spreadRadius: 200,
              blurRadius: 100,
              offset: const Offset(0, 230),
            ),
          ],
        ),
        width: double.infinity,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            FloatingActionButton.small(
              heroTag: 'FAB',
              backgroundColor: Theme.of(context).colorScheme.primary,
              foregroundColor: Colors.white,
              onPressed: isFormValid!
                  ? onPressedFunction as void Function()?
                  : () {
                      FocusScope.of(context).unfocus();
                    },
              child: Transform.rotate(
                angle: isFormValid! ? 0 : math.pi / 2,
                child: const Icon(
                  Icons.keyboard_hide_outlined,
                  size: 20,
                ),
              ), //keypad down here
            ),
          ],
        ),
      );
    } else {
      return const SizedBox.shrink();
    }
  }
}

class NoScalingAnimation extends FloatingActionButtonAnimator {
  @override
  Offset getOffset({Offset? begin, required Offset end, double? progress}) {
    return end;
  }

  @override
  Animation<double> getRotationAnimation({required Animation<double> parent}) {
    return Tween<double>(begin: 1.0, end: 1.0).animate(parent);
  }

  @override
  Animation<double> getScaleAnimation({required Animation<double> parent}) {
    return Tween<double>(begin: 1.0, end: 1.0).animate(parent);
  }
}
