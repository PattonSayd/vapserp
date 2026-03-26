import 'package:flutter/material.dart';

class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverList.separated(
      separatorBuilder: (context, index) {
        return const SizedBox(height: 5);
      },
      itemCount: 10,
      itemBuilder: (context, index) {
        return Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
            side: BorderSide(
              color: Theme.of(context).colorScheme.outline,
              width: 1,
            ),
          ),
          elevation: 0,
          color: Theme.of(context).colorScheme.surfaceBright.withValues(
            alpha: 0.6,
          ),
          clipBehavior: Clip.antiAlias,
          child: ListTile(
            contentPadding: const EdgeInsets.all(10),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            leading: ClipRRect(
              borderRadius: BorderRadiusGeometry.circular(8),
              child: Image.network(
                'https://picsum.photos/200',
              ),
            ),
            title: Row(
              children: [
                Expanded(
                  child: Text(
                    "Dell Latitude 50${index + 1}",
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Badge(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  label: Text(
                    '${index * 10} pcs',
                    style: TextStyle(
                      // fontSize: 12 / reducedTextScale(context),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  backgroundColor: Theme.of(
                    context,
                  ).colorScheme.error,
                  textColor: Theme.of(
                    context,
                  ).colorScheme.surface,
                ),
              ],
            ),
            isThreeLine: true,
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "PRD: Code ${index * 1}",
                  style: const TextStyle(
                    fontSize: 16,
                  ),
                ),
                Row(
                  children: [
                    const Expanded(
                      child: Text(
                        "Warehouse: Baku",
                        style: TextStyle(
                          fontSize: 14,
                        ),
                      ),
                    ),
                    Icon(
                      Icons.edit,
                      color: Theme.of(context).colorScheme.secondary,
                      size: 20,
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
