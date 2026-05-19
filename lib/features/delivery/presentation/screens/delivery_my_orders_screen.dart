import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class DeliveryMyOrdersScreen extends StatefulWidget {
  const DeliveryMyOrdersScreen({super.key});

  @override
  State<DeliveryMyOrdersScreen> createState() =>
      _DeliveryMyOrdersScreenState();
}

class _DeliveryMyOrdersScreenState
    extends State<DeliveryMyOrdersScreen> {

  List<QueryDocumentSnapshot> orders = [];

  final Color primaryColor = const Color(0xFF14B8A6);

  @override
  void initState() {
    super.initState();
    fetchOrders();
  }

  Future<void> fetchOrders() async {
    final snapshot = await FirebaseFirestore.instance
        .collection("orders")
        .where("deliveryBoyId", isEqualTo: "boy_1")
        .get();

    setState(() {
      orders = snapshot.docs;
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xFFF0FDFA),

      appBar: AppBar(
        backgroundColor: primaryColor,
        title: const Text("My Deliveries"),
      ),

      body: orders.isEmpty
          ? const Center(child: Text("No Assigned Orders"))
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: orders.length,
              itemBuilder: (context, index) {

                final order = orders[index];
                final data = order.data() as Map<String, dynamic>;

                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(14),

                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.shade200,
                        blurRadius: 6,
                      )
                    ],
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      Text(
                        "₹ ${data["totalAmount"]}",
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 8),

                      Text("Status: ${data["status"]}"),

                      const SizedBox(height: 10),

                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                          ),
                          onPressed: () async {

                            await FirebaseFirestore.instance
                                .collection("orders")
                                .doc(order.id)
                                .update({
                              "status": "delivered",
                            });

                            fetchOrders();
                          },
                          child: const Text("Mark as Delivered"),
                        ),
                      )
                    ],
                  ),
                );
              },
            ),
    );
  }
}