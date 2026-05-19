import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../data/models/order_model.dart';

class OrderProvider extends ChangeNotifier {

  List<OrderModel> orders = [];
  bool isLoading = false;

  /// 🔽 FETCH ORDERS (USER SIDE)
  Future<void> fetchOrders() async {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      print("❌ User is null");
      return;
    }

    isLoading = true;
    notifyListeners();

    try {
      final snapshot = await FirebaseFirestore.instance
          .collection("orders")
          .where("userId", isEqualTo: user.uid)
          .get();

      orders = snapshot.docs.map((doc) {
        final data = doc.data();

        return OrderModel(
          userId: data["userId"] ?? "",
          totalPrice: (data["totalAmount"] ?? 0).toDouble(),
          items: List<Map<String, dynamic>>.from(data["items"] ?? []),
          status: data["status"] ?? "pending",
          orderDate: (data["orderDate"] as Timestamp).toDate(),
        );
      }).toList();

    } catch (e) {
      print("❌ Fetch Error: $e");
    }

    isLoading = false;
    notifyListeners();
  }

  /// 🔽 PLACE ORDER (USER SIDE)
  Future<void> placeOrder(OrderModel order) async {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      print("❌ User not logged in");
      return;
    }

    try {
      isLoading = true;
      notifyListeners();

      await FirebaseFirestore.instance
          .collection("orders")
          .add({
        "userId": user.uid,
        "totalAmount": order.totalPrice,
        "items": order.items,
        "status": "pending", // 🔥 default
        "orderDate": Timestamp.fromDate(order.orderDate),
      });

      print("✅ Order Saved Successfully");

      await fetchOrders();

    } catch (e) {
      print("❌ Error placing order: $e");
    }

    isLoading = false;
    notifyListeners();
  }

  /// 🔥🔥 NEW — ADMIN FETCH ALL ORDERS
  Future<List<QueryDocumentSnapshot>> fetchAllOrders() async {
    final snapshot = await FirebaseFirestore.instance
        .collection("orders")
        .get();

    return snapshot.docs;
  }

  /// 🔥🔥 NEW — UPDATE ORDER STATUS
  Future<void> updateOrderStatus(String docId, String status) async {
    try {
      await FirebaseFirestore.instance
          .collection("orders")
          .doc(docId)
          .update({
        "status": status,
      });

      print("✅ Status Updated → $status");

    } catch (e) {
      print("❌ Update Error: $e");
    }
  }
}