class CartItem {
  final String id;       // ✅ ADD
  final String name;
  final String image;    // ✅ ADD
  final double price;
  int quantity;

  CartItem({
    required this.id,
    required this.name,
    required this.image,
    required this.price,
    this.quantity = 1,
  });

  List<Map<String, dynamic>> get items => [];

  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "name": name,
      "price": price,
      "image": image,
      "quantity": quantity,
    };
  }
}