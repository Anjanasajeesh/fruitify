import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruitfy/data/models/fruit_model.dart';
import 'package:fruitfy/data/repositories/fruit_repository.dart';
import 'package:fruitfy/logic/fruit/fruit_state.dart';

class FruitCubit extends Cubit<FruitState> {
  final FruitRepository repository;

  FruitCubit(this.repository) : super(FruitInitial());

  List<Fruit> fruits = [];

  void loadFruits() async {
    try {
      emit(FruitLoading());

      fruits = await repository.getFruits();

      emit(FruitLoaded(fruits));
    } catch (e) {
      emit(FruitError(e.toString()));
    }
  }

  void loadFruitDetail(int id) async {
    emit(FruitLoading());

    final fruit = await repository.getFruitDetail(id);

    emit(FruitDetailLoaded(fruit));
  }

  void increaseQuantity(Fruit fruit) {
    fruit.cartQuantity++;
    emit(FruitLoaded(fruits));
  }

  void decreaseQuantity(Fruit fruit) {
    if (fruit.cartQuantity > 0) {
      fruit.cartQuantity--;
      emit(FruitLoaded(fruits));
    }
  }
}
