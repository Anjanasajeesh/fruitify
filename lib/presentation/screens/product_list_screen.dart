import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruitfy/logic/fruit/fruit_cubit.dart';
import 'package:fruitfy/logic/fruit/fruit_state.dart';
import 'package:fruitfy/presentation/screens/product_detail_screen.dart';
import 'package:fruitfy/presentation/widgets/fruit_card.dart';

class ProductListScreen extends StatelessWidget {
  const ProductListScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Fruits & Vegetables")),
      body: BlocBuilder<FruitCubit, FruitState>(
        builder: (context, state) {
          if (state is FruitLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is FruitLoaded) {
            return GridView.builder(
              padding: const EdgeInsets.all(10),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.75,
              ),
              itemCount: state.fruits.length,
              itemBuilder: (context, index) {
                final fruit = state.fruits[index];

                return FruitCard(
                  fruit: fruit,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ProductDetailScreen(id: fruit.id),
                      ),
                    );
                  },
                  onAdd: () =>
                      context.read<FruitCubit>().increaseQuantity(fruit),
                  onIncrease: () =>
                      context.read<FruitCubit>().increaseQuantity(fruit),
                  onDecrease: () =>
                      context.read<FruitCubit>().decreaseQuantity(fruit),
                );
              },
            );
          }

          if (state is FruitError) {
            return Center(child: Text(state.message));
          }

          return const SizedBox();
        },
      ),
    );
  }
}
