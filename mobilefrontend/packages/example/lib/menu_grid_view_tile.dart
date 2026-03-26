import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF6C63FF),
        fontFamily: 'Roboto',
      ),
      home: const GridTilesPage(),
    );
  }
}

class GridTilesPage extends StatelessWidget {
  const GridTilesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final items = <TileItem>[
      TileItem(
        'Заметки',
        '12 новых',
        Icons.sticky_note_2,
        const Color(0xFF6C63FF),
      ),
      TileItem('Фото', '256 файлов', Icons.photo, const Color(0xFF00BFA6)),
      TileItem(
        'Музыка',
        'Плейлист дня',
        Icons.music_note,
        const Color(0xFFFF6F61),
      ),
      TileItem(
        'Календарь',
        'Встреча 14:00',
        Icons.event,
        const Color(0xFFFFB300),
      ),
      TileItem(
        'Задачи',
        '4 активных',
        Icons.check_circle,
        const Color(0xFF7E57C2),
      ),
      TileItem(
        'Статистика',
        'Отчёт доступен',
        Icons.insights,
        const Color(0xFF26A69A),
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Плитки 2 колонки'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          itemCount: items.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // две колонки
            crossAxisSpacing: 4, // горизонтальный отступ
            mainAxisSpacing: 4, // вертикальный отступ
            childAspectRatio: 1, // соотношение сторон плитки
          ),
          itemBuilder: (context, index) {
            final item = items[index];
            return _TileCard(
              item: item,
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Нажато: ${item.title}')),
                );
              },
            );
          },
        ),
      ),
    );
  }
}

class TileItem {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;

  TileItem(this.title, this.subtitle, this.icon, this.color);
}

class _TileCard extends StatefulWidget {
  const _TileCard({required this.item, this.onTap});
  final TileItem item;
  final VoidCallback? onTap;

  @override
  State<_TileCard> createState() => _TileCardState();
}

class _TileCardState extends State<_TileCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final c = widget.item.color;
    final gradient = LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        c.withOpacity(0.95),
        c.withOpacity(0.70),
      ],
    );

    return AnimatedScale(
      scale: _pressed ? 0.98 : 1.0,
      duration: const Duration(milliseconds: 120),
      child: GestureDetector(
        onTapDown: (_) => setState(() => _pressed = true),
        onTapCancel: () => setState(() => _pressed = false),
        onTap: () {
          setState(() => _pressed = false);
          widget.onTap?.call();
        },
        child: Card(
          elevation: 8,
          shadowColor: c.withOpacity(0.35),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          clipBehavior: Clip.antiAlias,
          child: Stack(
            children: [
              // фон с градиентом и декоративными бликами
              Container(
                decoration: BoxDecoration(gradient: gradient),
              ),
              Positioned(
                right: -24,
                top: -24,
                child: _Bubble(color: Colors.white.withOpacity(0.15), size: 96),
              ),
              Positioned(
                left: -16,
                bottom: -16,
                child: _Bubble(color: Colors.white.withOpacity(0.12), size: 72),
              ),

              // содержимое
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // иконка
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.22),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.25),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.08),
                            blurRadius: 12,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: Icon(
                        widget.item.icon,
                        size: 28,
                        color: Colors.white,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      widget.item.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                        fontSize: 20,
                        height: 1.1,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      widget.item.subtitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.92),
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),

              // бейдж в углу (пример)
              Positioned(
                top: 12,
                right: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.star_rounded, size: 16, color: c),
                      const SizedBox(width: 4),
                      Text(
                        'Новое',
                        style: TextStyle(
                          color: c,
                          fontWeight: FontWeight.w700,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Bubble extends StatelessWidget {
  const _Bubble({required this.color, required this.size});
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.01),
            blurRadius: 24,
            spreadRadius: 4,
          ),
        ],
      ),
    );
  }
}

// import 'package:flutter/material.dart';

// void main() => runApp(const ERPApp());

// class ERPApp extends StatelessWidget {
//   const ERPApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'ERP Menu',
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(
//         useMaterial3: true,
//         colorScheme: ColorScheme.fromSeed(
//           brightness: Brightness.light,
//           seedColor: const Color(0xFF2563EB),
//           primary: const Color(0xFF2563EB),
//           onPrimary: const Color(0xFFFFFFFF),
//           primaryContainer: const Color(0xFFE8EFFD),
//           onPrimaryContainer: const Color(0xFF212121),
//           secondary: const Color(0xFF7A7F99),
//           onSecondary: const Color(0xFFFFFFFF),
//           surfaceDim: const Color(0xFFE6EAF3),
//           surface: const Color(0xFFf0f1f4), // old <- 0xFFFFFFFF
//           onSurface: const Color(0xff191B23),
//           surfaceBright: const Color(0xFFFFFFFF), // old <- 0xFFF4F5F8
//           surfaceContainerLow: const Color(0xFFF1F4FB),
//           surfaceContainer: const Color(0xFFE9EDF7),
//           surfaceContainerHigh: const Color(0xFFE3E8F3),
//           surfaceContainerHighest: const Color(0xFFDEE3EF),
//           onSurfaceVariant: const Color(0xFF7A7F99),
//           inverseSurface: const Color(0xFF2E3039),
//           onInverseSurface: const Color(0xffF0F0FB),
//           outline: const Color(0xFFDCDFEC),
//           outlineVariant: const Color(0xFFEFF0F6),
//           inversePrimary: const Color(0xFFB3C5FF),
//         ),
//         fontFamily: 'Roboto',
//       ),
//       home: const ERPMenuPage(),
//     );
//   }
// }

// class ERPMenuPage extends StatelessWidget {
//   const ERPMenuPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final items = <_MenuItem>[
//       _MenuItem(
//         'Stock Management',
//         Icons.inventory_2_outlined,
//         '/stock',
//         'Warehouse & items',
//       ),
//       _MenuItem(
//         'Sales Management',
//         Icons.point_of_sale,
//         '/sales',
//         'Orders & invoices',
//       ),
//       _MenuItem(
//         'Finance Management',
//         Icons.account_balance_wallet_outlined,
//         '/finance',
//         'GL & payments',
//       ),
//       _MenuItem(
//         'Procurement',
//         Icons.shopping_bag_outlined,
//         '/procurement',
//         'PO & vendors',
//       ),
//       _MenuItem(
//         'HR & Payroll',
//         Icons.badge_outlined,
//         '/hr',
//         'People & salaries',
//       ),
//       _MenuItem('CRM', Icons.groups_2_outlined, '/crm', 'Leads & customers'),
//       _MenuItem(
//         'Production',
//         Icons.factory_outlined,
//         '/production',
//         'BOM & work orders',
//       ),
//       _MenuItem('Reports', Icons.insights_outlined, '/reports', 'Dashboards'),
//       _MenuItem(
//         'Settings',
//         Icons.settings_outlined,
//         '/settings',
//         'Configuration',
//       ),
//     ];

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('ERP'),
//         centerTitle: true,
//       ),
//       body: SafeArea(
//         child: Padding(
//           padding: const EdgeInsets.all(16),
//           child: GridView.builder(
//             itemCount: items.length,
//             gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//               crossAxisCount: 2, // ровно 2 колонки
//               mainAxisSpacing: 16,
//               crossAxisSpacing: 16,
//               // childAspectRatio: 1.1,
//               mainAxisExtent: 155,
//             ),
//             itemBuilder: (context, i) => _ERPMenuTile(item: items[i]),
//           ),
//         ),
//       ),
//     );
//   }
// }

// class _MenuItem {
//   final String title;
//   final IconData icon;
//   final String route;
//   final String subtitle;

//   _MenuItem(this.title, this.icon, this.route, this.subtitle);
// }

// class _ERPMenuTile extends StatelessWidget {
//   const _ERPMenuTile({required this.item});
//   final _MenuItem item;

//   @override
//   Widget build(BuildContext context) {
//     final cs = Theme.of(context).colorScheme;

//     return InkWell(
//       onTap: () {
//         // навигация по route (пока заглушка)
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text('Open: ${item.title}')),
//         );
//         // Navigator.pushNamed(context, item.route);
//       },
//       borderRadius: BorderRadius.circular(20),
//       child: Ink(
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(20),
//           gradient: LinearGradient(
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//             colors: [
//               cs.primaryContainer.withOpacity(0.85),
//               cs.secondaryContainer.withOpacity(0.85),
//             ],
//           ),
//           boxShadow: [
//             BoxShadow(
//               color: cs.primary.withOpacity(0.12),
//               offset: const Offset(0, 4),
//               blurRadius: 6,
//             ),
//           ],
//         ),
//         child: Stack(
//           children: [
//             // лёгкий декоративный бликующий круг
//             Positioned(
//               right: -20,
//               top: -20,
//               child: Container(
//                 width: 120,
//                 height: 120,
//                 decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   color: Colors.white.withOpacity(0.12),
//                 ),
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.all(16),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   _IconBadge(icon: item.icon),
//                   const Spacer(),
//                   Text(
//                     item.title,
//                     maxLines: 2,
//                     overflow: TextOverflow.ellipsis,
//                     style: Theme.of(context).textTheme.titleMedium?.copyWith(
//                       fontWeight: FontWeight.w700,
//                     ),
//                   ),
//                   const SizedBox(height: 4),
//                   Text(
//                     item.subtitle,
//                     maxLines: 1,
//                     overflow: TextOverflow.ellipsis,
//                     style: Theme.of(context).textTheme.bodySmall?.copyWith(
//                       color: cs.onSurface.withOpacity(0.7),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class _IconBadge extends StatelessWidget {
//   const _IconBadge({required this.icon});
//   final IconData icon;

//   @override
//   Widget build(BuildContext context) {
//     final cs = Theme.of(context).colorScheme;
//     return Container(
//       padding: const EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         color: cs.primary.withOpacity(0.10),
//         borderRadius: BorderRadius.circular(16),
//         border: Border.all(color: cs.primary.withOpacity(0.18)),
//       ),
//       child: Icon(icon, size: 28, color: cs.primary),
//     );
//   }
// }

//! neobrutalism example

// import 'package:flutter/material.dart';

// void main() => runApp(const ERPNeoBrutApp());

// class ERPNeoBrutApp extends StatelessWidget {
//   const ERPNeoBrutApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'ERP Menu – Neobrutalism',
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(
//         useMaterial3: true,
//         scaffoldBackgroundColor: const Color(0xFFFFF8E1), // теплый бумажный фон
//         textTheme: Typography.englishLike2021.apply(
//           fontFamily: 'Roboto',
//           bodyColor: const Color(0xFF111111),
//           displayColor: const Color(0xFF111111),
//         ),
//       ),
//       home: const ERPNeoBrutMenu(),
//     );
//   }
// }

// class ERPNeoBrutMenu extends StatelessWidget {
//   const ERPNeoBrutMenu({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final items = <_MenuItem>[
//       _MenuItem(
//         'Stock Management',
//         Icons.inventory_2_outlined,
//         const Color(0xFFFFD166),
//       ),
//       _MenuItem(
//         'Sales Management',
//         Icons.point_of_sale,
//         const Color(0xFF80ED99),
//       ),
//       _MenuItem(
//         'Finance Management',
//         Icons.account_balance_wallet_outlined,
//         const Color(0xFF9ADCFF),
//       ),
//       _MenuItem(
//         'Procurement',
//         Icons.shopping_bag_outlined,
//         const Color(0xFFFFA1C9),
//       ),
//       _MenuItem('HR & Payroll', Icons.badge_outlined, const Color(0xFFFFC6A5)),
//       _MenuItem('CRM', Icons.groups_2_outlined, const Color(0xFFA1F0C4)),
//       _MenuItem('Production', Icons.factory_outlined, const Color(0xFFFFF275)),
//       _MenuItem('Reports', Icons.insights_outlined, const Color(0xFFBDB2FF)),
//       _MenuItem('Settings', Icons.settings_outlined, const Color(0xFFFF8B94)),
//     ];

//     return Scaffold(
//       body: SafeArea(
//         child: Padding(
//           padding: const EdgeInsets.all(18),
//           child: GridView.builder(
//             itemCount: items.length,
//             gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//               crossAxisCount: 3, // три колонки
//               mainAxisSpacing: 18,
//               crossAxisSpacing: 18,
//               childAspectRatio: 0.45,
//             ),
//             itemBuilder: (context, i) => _NeoBrutTile(item: items[i]),
//           ),
//         ),
//       ),
//     );
//   }
// }

// class _MenuItem {
//   final String title;
//   final IconData icon;
//   final Color color;
//   const _MenuItem(this.title, this.icon, this.color);
// }

// class _NeoBrutTile extends StatefulWidget {
//   const _NeoBrutTile({required this.item});
//   final _MenuItem item;

//   @override
//   State<_NeoBrutTile> createState() => _NeoBrutTileState();
// }

// class _NeoBrutTileState extends State<_NeoBrutTile> {
//   bool _hovered = false;
//   bool _pressed = false;

//   @override
//   Widget build(BuildContext context) {
//     // параметры «необрют» тени
//     const shadowColor = Color(0xFF111111);
//     final offset = _pressed
//         ? const Offset(4, 4)
//         : (_hovered ? const Offset(10, 10) : const Offset(8, 8));

//     return MouseRegion(
//       onEnter: (_) => setState(() => _hovered = true),
//       onExit: (_) => setState(() => _hovered = false),
//       child: GestureDetector(
//         onTapDown: (_) => setState(() => _pressed = true),
//         onTapCancel: () => setState(() => _pressed = false),
//         onTapUp: (_) => setState(() => _pressed = false),
//         onTap: () {
//           ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(content: Text('Open: ${widget.item.title}')),
//           );
//         },
//         child: AnimatedContainer(
//           duration: const Duration(milliseconds: 120),
//           transform: Matrix4.identity()
//             ..translate(
//               _pressed ? 2.0 : (_hovered ? -2.0 : 0.0),
//               _pressed ? 2.0 : (_hovered ? -2.0 : 0.0),
//             ),
//           decoration: BoxDecoration(
//             color: widget.item.color,
//             borderRadius: BorderRadius.circular(12),
//             border: Border.all(color: shadowColor, width: 3), // жирный контур
//             boxShadow: [
//               BoxShadow(
//                 color: shadowColor,
//                 offset: offset,
//                 blurRadius: 0, // без блюра — «плоская» бумажная тень
//               ),
//             ],
//           ),
//           child: Stack(
//             children: [
//               // стикер-уголок
//               Positioned(
//                 left: 10,
//                 top: 10,
//                 child: Container(
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 8,
//                     vertical: 4,
//                   ),
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     border: Border.all(color: shadowColor, width: 2),
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                   child: const Text(
//                     'ERP',
//                     style: TextStyle(
//                       fontWeight: FontWeight.w900,
//                       letterSpacing: 0.2,
//                     ),
//                   ),
//                 ),
//               ),
//               // контент плитки
//               Center(
//                 child: Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 12),
//                   child: Column(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Container(
//                         padding: const EdgeInsets.all(14),
//                         decoration: BoxDecoration(
//                           color: Colors.white,
//                           border: Border.all(color: shadowColor, width: 2),
//                           borderRadius: BorderRadius.circular(10),
//                         ),
//                         child: Icon(
//                           widget.item.icon,
//                           size: 42,
//                           color: const Color(0xFF111111),
//                         ),
//                       ),
//                       const SizedBox(height: 16),
//                       Text(
//                         widget.item.title.toUpperCase(),
//                         textAlign: TextAlign.center,
//                         maxLines: 2,
//                         overflow: TextOverflow.ellipsis,
//                         style: const TextStyle(
//                           fontSize: 15,
//                           fontWeight: FontWeight.w900,
//                           height: 1.15,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//               // стрелка действия
//               Positioned(
//                 right: 12,
//                 bottom: 12,
//                 child: Container(
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     border: Border.all(color: shadowColor, width: 2),
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                   child: const Padding(
//                     padding: EdgeInsets.all(8.0),
//                     child: Icon(
//                       Icons.arrow_outward_rounded,
//                       size: 18,
//                       color: Color(0xFF111111),
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
