class ApiConstants {
  static const String baseUrl = "https://tigrid.floem.app";

  static const String fruits = "$baseUrl/fruits";
  static String fruitDetail(int id) {
    return "$baseUrl/fruit/$id";
  }
}
