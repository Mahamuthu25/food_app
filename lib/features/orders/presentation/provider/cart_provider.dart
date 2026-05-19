import 'package:flutter/material.dart';
import '../../data/models/cart_model.dart';

class CartProvider extends ChangeNotifier {

  List<CartItem> cartItems = [];

  /// ➕ ADD ITEM
  void addItem(CartItem item) {
    final index = cartItems.indexWhere((e) => e.id == item.id);

    if (index != -1) {
      cartItems[index].quantity += item.quantity;
    } else {
      cartItems.add(item);
    }

    notifyListeners();
  }

  /// 🔼 INCREASE
  void increaseQuantity(CartItem item) {
    item.quantity++;
    notifyListeners();
  }

  /// 🔽 DECREASE
  void decreaseQuantity(CartItem item) {
    if (item.quantity > 1) {
      item.quantity--;
    } else {
      cartItems.remove(item);
    }
    notifyListeners();
  }

  /// ❌ REMOVE
  void removeItem(String id) {
    cartItems.removeWhere((e) => e.id == id);
    notifyListeners();
  }

  /// 🧹 CLEAR
  void clearCart() {
    cartItems.clear();
    notifyListeners();
  }

  /// 💰 TOTAL PRICE
  double get totalPrice {
    double total = 0;
    for (var item in cartItems) {
      total += item.price * item.quantity;
    }
    return total;
  }

  // 🔥🔥🔥 NEW METHOD (MOST IMPORTANT)

  /// 🧾 Convert Cart → Order Items
  List<Map<String, dynamic>> getOrderItems() {
    return cartItems.map((item) {
      return {
        "foodId": item.id,
        "name": item.name,
        "price": item.price,
        "quantity": item.quantity,
        "image": item.image,
      };
    }).toList();
  }
}