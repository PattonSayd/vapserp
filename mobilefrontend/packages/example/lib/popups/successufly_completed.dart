import 'package:flutter/material.dart';

class SuccessScreen extends StatelessWidget {
  final String title;
  final String? message;
  final VoidCallback? onContinue;

  const SuccessScreen({
    super.key,
    required this.title,
    this.message,
    this.onContinue,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // ✅ Анимация круга с галочкой
              TweenAnimationBuilder<double>(
                duration: const Duration(milliseconds: 600),
                tween: Tween(begin: 0.0, end: 1.0),
                builder: (context, value, child) {
                  return Transform.scale(
                    scale: value,
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.green.shade100,
                      ),
                      padding: const EdgeInsets.all(24),
                      child: const Icon(
                        Icons.check_rounded,
                        color: Colors.green,
                        size: 64,
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 24),

              // Заголовок
              Text(
                title,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: Colors.black87,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),

              if (message != null) ...[
                const SizedBox(height: 12),
                Text(
                  message!,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Colors.black54,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],

              const SizedBox(height: 32),

              // Кнопка продолжения
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 14,
                  ),
                ),
                onPressed: onContinue ?? () => Navigator.pop(context),
                child: const Text(
                  "Continue",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

  // Navigator.push(
  //   context,
  //   MaterialPageRoute(
  //     builder: (_) => const SuccessScreen(
  //       title: "Process Completed",
  //       message: "Your main group has been created successfully.",
  //     ),
  //   ),
  // );
