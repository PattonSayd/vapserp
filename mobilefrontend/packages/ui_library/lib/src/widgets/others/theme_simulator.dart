import 'package:flutter/material.dart';

class ThemeSimulator extends StatelessWidget {
  final ColorScheme colorScheme;

  const ThemeSimulator({
    super.key,
    required this.colorScheme,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(8),
      ),
      padding: const EdgeInsets.all(4),
      child: LayoutBuilder(
        builder: (context, constraints) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _contentCard(colorScheme.primary, constraints),
              const SizedBox(height: 4),
              _contentCard(colorScheme.primaryContainer, constraints),
              const SizedBox(height: 4),
              _contentCard(colorScheme.surfaceContainer, constraints),
              const SizedBox(height: 4),
              _contentCard(colorScheme.secondaryContainer, constraints),
              const SizedBox(height: 4),
              const Spacer(),
              Container(
                height: constraints.maxHeight * 0.15,
                decoration: BoxDecoration(
                  color: colorScheme.surface,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Icon(
                      Icons.home,
                      size: constraints.maxHeight * 0.094,
                      color: colorScheme.primary,
                    ),
                    Icon(
                      Icons.search,
                      size: constraints.maxHeight * 0.094,
                      color: colorScheme.onSurfaceVariant,
                    ),
                    Icon(
                      Icons.person,
                      size: constraints.maxHeight * 0.094,
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _contentCard(Color color, BoxConstraints constraints) {
    final height = constraints.maxHeight * 0.135;

    return Container(
      height: height,
      padding: EdgeInsets.symmetric(horizontal: height * 0.25),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}
