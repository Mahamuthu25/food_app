class FoodModel {
  final String id;
  final String name;
  final String description;
  final double price;
  final String image;
  int quantity; 

  FoodModel({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.image,
     this.quantity = 1,
  });

  factory FoodModel.fromMap(Map<String, dynamic> map, String id) {
    return FoodModel(
      id: id,
      name: map['name'] ?? '',
      description: map['description'] ?? '',
      price: (map['price'] ?? 0).toDouble(),
      image: map['image'] ?? '',
      quantity: map['quantity'] ?? 1,
    );
  }
}