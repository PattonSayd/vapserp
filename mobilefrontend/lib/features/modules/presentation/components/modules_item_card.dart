import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:vaps_erp/app/router/app_router.gr.dart';
import 'package:vaps_erp/features/modules/domain/module.dart';

class ModulesItemCard extends StatelessWidget {
  const ModulesItemCard({super.key, required this.module});

  final Module module;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return GestureDetector(
      onTap: () {
        context.pushRoute(SubmodulesRoute(module: module));
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox.square(
            dimension: 70,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: scheme.surfaceBright,
                borderRadius: BorderRadius.circular(26),
                boxShadow: [
                  BoxShadow(
                    color: scheme.shadow.withValues(alpha: .1),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Icon(
                module.metadata.moduleIcon,
                size: 30,
                color: module.metadata.moduleIconColor(context),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            module.metadata.localize(context),
            textAlign: TextAlign.center,
            overflow: TextOverflow.visible,
            maxLines: 2,
            style: const TextStyle(
              fontSize: 14,
              height: 1.2,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
