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
      title: 'Modules UI',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const CustomProductsScreen(),
    );
  }
}

class CustomProductsScreen extends StatelessWidget {
  const CustomProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme scheme = theme.colorScheme;

    final double screenH = MediaQuery.sizeOf(context).height;
    final double headerH = screenH * (234 / 844);
    return Scaffold(
      body: Stack(
        children: [
          Column(
            children: [
              Container(
                height: headerH,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: scheme.primary,
                ),
                child: CustomPaint(
                  painter: _HeaderPainter(),
                ),
              ),
              const Expanded(
                child: CustomPaint(
                  painter: BottomHeaderPainter(),
                  child: SizedBox(width: double.infinity),
                ),
              ),
            ],
          ),
          CustomScrollView(
            slivers: [
              SliverAppBar(
                elevation: 0,
                scrolledUnderElevation: 0,
                shadowColor: Colors.blue,
                surfaceTintColor: Colors.blue,
                backgroundColor: Colors.transparent, //scheme.primary,
                floating: false,
                pinned: true,
                forceMaterialTransparency: false,
                title: Text(
                  'All Modules',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                // actions: action,
                bottom: PreferredSize(
                  preferredSize: Size.fromHeight(56),
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(16, 0, 16, 8),
                    child: TextField(
                      decoration: InputDecoration(
                        isDense: true,
                        hintText: 'Search Modules',
                        prefixIcon: Icon(Icons.search),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.all(
                            Radius.circular(20.0),
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.all(
                            Radius.circular(20.0),
                          ),
                          borderSide: BorderSide(
                            color: Colors.white,
                            width: 1.5,
                          ),
                        ),
                        filled: true,
                        fillColor: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
              const SliverToBoxAdapter(
                child: SizedBox(height: 20.0),
              ),
              SliverGrid(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  mainAxisSpacing: 20.0,
                  crossAxisSpacing: 20.0,
                  childAspectRatio: 0.8,
                ),
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    // Sample module data
                    final module = Module(
                      name: 'Module ${index + 1}',
                      icon: Icons.apps,
                      color: Colors.white,
                    );
                    return ModuleTile(module: module);
                  },
                  childCount: 70, // Total number of modules
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// --- Data Model for Modules ---
class Module {
  final String name;
  final IconData icon;
  final Color color;

  Module({required this.name, required this.icon, required this.color});
}

class BottomHeaderPainter extends CustomPainter {
  const BottomHeaderPainter({this.color = Colors.white});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;

    final baseHeight = 0.0;
    final depth = 0.07;

    final path = Path()
      ..moveTo(0, size.height * baseHeight)
      ..quadraticBezierTo(
        size.width / 2,
        size.height * (baseHeight - depth),
        size.width,
        size.height * baseHeight,
      )
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant BottomHeaderPainter oldDelegate) => false;
}

// --- Module Tile Widget ---
class ModuleTile extends StatelessWidget {
  final Module module;

  const ModuleTile({super.key, required this.module});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 70,
          width: 70,
          child: Card(
            elevation: 2,
            child: Icon(
              module.icon,
              size: 30,
            ),
          ),
        ),
        const SizedBox(height: 8.0),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4.0),
          child: Text(
            module.name,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}

class _HeaderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    const int lines = 18;
    const double gap = 10;

    for (int i = 0; i < lines; i++) {
      final double t = i / (lines - 1);
      final double ease = 1 - (t * t);
      final double alpha = 0.02 + 0.14 * ease;

      final double strokeW = 1.6 * ease;

      final stroke = Paint()
        ..color = Colors.white.withValues(alpha: alpha.clamp(0.0, 1.0))
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeW;

      final y = (size.height + 52) - i * gap;
      final p = Path()
        ..moveTo(0, y)
        ..quadraticBezierTo(
          size.width * 0.5,
          y - 120,
          size.width,
          y,
        );
      canvas.drawPath(p, stroke);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
