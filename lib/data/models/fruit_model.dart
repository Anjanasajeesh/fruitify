class Fruit {
  final int id;
  final String name;
  final String description;
  final String image;
  final double price;
  final int quantity;
  final String? tag;

  int cartQuantity;

  Fruit({
    required this.id,
    required this.name,
    required this.description,
    required this.image,
    required this.price,
    required this.quantity,
    this.tag,
    this.cartQuantity = 0,
  });

  factory Fruit.fromJson(Map<String, dynamic> json) {
    return Fruit(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      image: json['image'],
      price: json['price'].toDouble(),
      quantity: json['quantity'],
      tag: json['tag'],
    );
  }
}
