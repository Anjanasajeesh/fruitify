import 'package:fruitfy/data/models/fruit_model.dart';
import 'package:fruitfy/data/services/fruit_service.dart';

class FruitRepository {
  final FruitService service;

  FruitRepository(this.service);

  Future<List<Fruit>> getFruits() {
    return service.fetchFruits();
  }

  Future<Fruit> getFruitDetail(int id) {
    return service.fetchFruitDetail(id);
  }
}
