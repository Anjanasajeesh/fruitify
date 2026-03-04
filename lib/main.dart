import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruitfy/data/repositories/fruit_repository.dart';
import 'package:fruitfy/data/services/fruit_service.dart';
import 'package:fruitfy/logic/fruit/fruit_cubit.dart';
import 'package:fruitfy/presentation/screens/product_list_screen.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => FruitCubit(FruitRepository(FruitService()))..loadFruits(),
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: ProductListScreen(),
      ),
    );
  }
}
