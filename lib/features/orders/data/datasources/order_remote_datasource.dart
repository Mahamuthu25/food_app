import 'package:cloud_firestore/cloud_firestore.dart';

class OrderRemoteDataSource {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  /// 🔽 GET ALL ORDERS (ADMIN)
  Future<List<QueryDocumentSnapshot>> fetchAllOrders() async {
    final snapshot = await firestore
        .collection("orders")
        .orderBy("orderDate", descending: true)
        .get();

    return snapshot.docs;
  }

  /// 🔽 UPDATE STATUS
  Future<void> updateOrderStatus(String docId, String status) async {
    await firestore.collection("orders").doc(docId).update({
      "status": status,
    });
  }
}