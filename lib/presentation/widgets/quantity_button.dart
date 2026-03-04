import 'package:flutter/material.dart';
import 'package:fruitfy/core/utils/app_colors.dart';

class QuantityButton extends StatelessWidget {
  final int quantity;
  final VoidCallback onIncrease;
  final VoidCallback onDecrease;
  const QuantityButton({
    super.key,
    required this.quantity,
    required this.onIncrease,
    required this.onDecrease,
  });
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            icon: const Icon(Icons.remove, color: Colors.white),
            onPressed: onDecrease,
          ),
          Text(
            quantity.toString(),
            style: const TextStyle(color: Colors.white),
          ),
          IconButton(
            icon: const Icon(Icons.add, color: Colors.white),
            onPressed: onIncrease,
          ),
        ],
      ),
    );
  }
}
