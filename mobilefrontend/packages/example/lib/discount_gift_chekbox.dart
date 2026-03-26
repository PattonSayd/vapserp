import 'package:flutter/material.dart';

class DiscountGiftCheckbox extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;

  const DiscountGiftCheckbox({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: const [
          BoxShadow(
            blurRadius: 3,
            offset: Offset(0, 1),
            color: Colors.black12,
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            'Discount',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
          Row(
            children: [
              const Text(
                'Подарок',
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(width: 8),
              Checkbox(
                value: value,
                onChanged: (v) => onChanged(v ?? false),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
