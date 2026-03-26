// Примеры использования:
import 'package:flutter/material.dart';

class VapsLogoExamples extends StatelessWidget {
  const VapsLogoExamples({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('VAPS Logo Examples')),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            // Стандартный логотип
            // const VapsIconLogo(width: 120, height: 120),

            // // Логотип с круглыми углами
            // VapsIconLogo(
            //   width: 120,
            //   height: 120,
            //   borderRadius: BorderRadius.circular(16),
            // ),

            // // Логотип без фона с закругленными углами
            // VapsIconLogo(
            //   width: 120,
            //   height: 120,
            //   showBackground: false,
            //   iconColor: Colors.blue,
            //   borderRadius: BorderRadius.circular(8),
            // ),

            // // Круглый логотип
            // VapsIconLogo(
            //   width: 120,
            //   height: 120,
            //   borderRadius: BorderRadius.circular(60), // полный круг
            //   gradientColors: [Colors.purple, Colors.pink],
            //   iconColor: Colors.white,
            // ),

            // // Логотип с разными радиусами углов
            // const VapsIconLogo(
            //   width: 120,
            //   height: 120,
            //   borderRadius: BorderRadius.only(
            //     topLeft: Radius.circular(20),
            //     topRight: Radius.circular(5),
            //     bottomLeft: Radius.circular(5),
            //     bottomRight: Radius.circular(20),
            //   ),
            //   gradientColors: [Colors.orange, Colors.red],
            // ),

            // // Логотип с отступами и закругленными углами
            // VapsIconLogo(
            //   width: 120,
            //   height: 120,
            //   padding: const EdgeInsets.all(8),
            //   borderRadius: BorderRadius.circular(12),
            //   gradientColors: [Colors.green, Colors.teal],
            // ),
          ],
        ),
      ),
    );
  }
}
