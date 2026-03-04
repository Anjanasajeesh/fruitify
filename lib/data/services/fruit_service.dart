import 'dart:convert';
import 'package:fruitfy/core/constants/api_constants.dart';
import 'package:fruitfy/data/models/fruit_model.dart';
import 'package:http/http.dart' as http;

class FruitService {
  Future<List<Fruit>> fetchFruits() async {
    final response = await http.get(Uri.parse(ApiConstants.fruits));

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);

      return data
          .map((e) => Fruit.fromJson(e))
          .where((fruit) => fruit.quantity > 0)
          .toList();
    } else {
      throw Exception("Failed to load fruits");
    }
  }

  Future<Fruit> fetchFruitDetail(int id) async {
    final response = await http.get(Uri.parse(ApiConstants.fruitDetail(id)));

    if (response.statusCode == 200) {
      return Fruit.fromJson(jsonDecode(response.body));
    } else {
      throw Exception("Failed to load detail");
    }
  }
}
