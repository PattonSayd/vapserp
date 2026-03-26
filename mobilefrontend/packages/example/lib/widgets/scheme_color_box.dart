import 'package:flutter/material.dart';

class SchemeColorBox extends StatelessWidget {
  const SchemeColorBox({super.key});

  @override
  Widget build(BuildContext context) {
    final schemeData = Theme.of(context).colorScheme;

    return InkWell(
      onTap: () {},
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _ColorTile(color: schemeData.primary),
                _ColorTile(color: schemeData.primaryContainer),
              ],
            ),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _ColorTile(color: schemeData.secondary),
                _ColorTile(color: schemeData.tertiary),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ColorTile extends StatelessWidget {
  const _ColorTile({
    required this.color,
  });

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 40,
      color: color,
      margin: const EdgeInsets.all(0.5),
    );
  }
}
