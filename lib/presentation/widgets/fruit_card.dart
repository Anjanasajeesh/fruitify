import 'package:flutter/material.dart';
import 'package:fruitfy/data/models/fruit_model.dart';
import 'package:fruitfy/presentation/widgets/quantity_button.dart';
import 'package:fruitfy/presentation/widgets/tag_badge.dart';

class FruitCard extends StatelessWidget {
  final Fruit fruit;
  final VoidCallback onTap;
  final VoidCallback onAdd;
  final VoidCallback onIncrease;
  final VoidCallback onDecrease;
  const FruitCard({
    super.key,
    required this.fruit,
    required this.onTap,
    required this.onAdd,
    required this.onIncrease,
    required this.onDecrease,
  });
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            children: [
              Stack(
                children: [
                  Image.network(fruit.image, height: 100, fit: BoxFit.cover),
                  if (fruit.tag != null) TagBadge(text: fruit.tag!),
                ],
              ),
              const SizedBox(height: 6),
              Text(fruit.name),
              Text("₹${fruit.price}"),
              fruit.cartQuantity == 0
                  ? ElevatedButton(onPressed: onAdd, child: const Text("ADD"))
                  : QuantityButton(
                      quantity: fruit.cartQuantity,
                      onIncrease: onIncrease,
                      onDecrease: onDecrease,
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
