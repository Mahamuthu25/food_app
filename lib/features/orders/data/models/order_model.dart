class OrderModel {
  final String userId;
  final List<Map<String, dynamic>> items;
  final double totalPrice;
  final String status;
  final DateTime orderDate;

  OrderModel({
    required this.userId,
    required this.items,
    required this.totalPrice,
    required this.status,
    required this.orderDate,
  });

  Map<String, dynamic> toMap() {
    return {
      "userId": userId,
      "items": items,
      "totalPrice": totalPrice,
      "status": status,
      "orderDate": orderDate,
    };
  }
}