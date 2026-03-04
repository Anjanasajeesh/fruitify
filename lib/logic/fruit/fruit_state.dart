import 'package:fruitfy/data/models/fruit_model.dart';

abstract class FruitState {}

class FruitInitial extends FruitState {}

class FruitLoading extends FruitState {}

class FruitLoaded extends FruitState {
  final List<Fruit> fruits;
  FruitLoaded(this.fruits);
}

class FruitDetailLoaded extends FruitState {
  final Fruit fruit;

  FruitDetailLoaded(this.fruit);
}

class FruitError extends FruitState {
  final String message;

  FruitError(this.message);
}
