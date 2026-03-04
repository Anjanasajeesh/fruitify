import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruitfy/logic/fruit/fruit_cubit.dart';
import 'package:fruitfy/logic/fruit/fruit_state.dart';

class ProductDetailScreen extends StatefulWidget {
  final int id;

  const ProductDetailScreen({super.key, required this.id});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  @override
  void initState() {
    super.initState();
    context.read<FruitCubit>().loadFruitDetail(widget.id);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<FruitCubit, FruitState>(
        builder: (context, state) {
          if (state is FruitLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is FruitDetailLoaded) {
            final fruit = state.fruit;

            return SingleChildScrollView(
              child: Column(
                children: [
                  Image.network(fruit.image),
                  const SizedBox(height: 10),
                  Text(fruit.name, style: const TextStyle(fontSize: 22)),
                  Text("₹${fruit.price}"),
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Text(fruit.description),
                  ),
                ],
              ),
            );
          }

          return const SizedBox();
        },
      ),
    );
  }
}
