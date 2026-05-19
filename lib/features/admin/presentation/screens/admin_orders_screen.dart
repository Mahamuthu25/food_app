import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:foodie_app/features/orders/presentation/provider/order_provider.dart';

class AdminOrdersScreen extends StatefulWidget {
  const AdminOrdersScreen({super.key});

  @override
  State<AdminOrdersScreen> createState() => _AdminOrdersScreenState();
}

class _AdminOrdersScreenState extends State<AdminOrdersScreen> {

  List<QueryDocumentSnapshot> orders = [];
  bool isLoading = true;

  final Color primaryColor = const Color(0xFF14B8A6);

  @override
  void initState() {
    super.initState();
    fetchOrders();
  }

  Future<void> fetchOrders() async {
    final provider =
        Provider.of<OrderProvider>(context, listen: false);

    final data = await provider.fetchAllOrders();

    setState(() {
      orders = data;
      isLoading = false;
    });
  }

  Color getStatusColor(String status) {
    switch (status) {
      case "confirmed":
        return Colors.green;
      case "delivered":
        return Colors.blue;
      default:
        return Colors.orange;
    }
  }

  IconData getStatusIcon(String status) {
    switch (status) {
      case "confirmed":
        return Icons.check_circle;
      case "delivered":
        return Icons.local_shipping;
      default:
        return Icons.access_time;
    }
  }

  @override
  Widget build(BuildContext context) {

    final provider = Provider.of<OrderProvider>(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF0FDFA),

      appBar: AppBar(
        backgroundColor: primaryColor,
        title: const Text("Orders Dashboard"),
        centerTitle: true,
        elevation: 0,
      ),

      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : orders.isEmpty
              ? const Center(child: Text("No Orders"))
              : ListView.builder(
                  padding: const EdgeInsets.all(14),
                  itemCount: orders.length,
                  itemBuilder: (context, index) {

                    final order = orders[index];
                    final data = order.data() as Map<String, dynamic>;

                    final status = data["status"];
                    final items = data["items"] ?? [];

                    return Container(
                      margin: const EdgeInsets.only(bottom: 14),
                      padding: const EdgeInsets.all(16),

                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.shade200,
                            blurRadius: 10,
                          )
                        ],
                      ),

                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          /// 🆔 ORDER ID
                          Text(
                            "Order ID: ${order.id.substring(0, 6)}",
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey.shade600,
                            ),
                          ),

                          const SizedBox(height: 8),

                          /// 💰 PRICE + STATUS
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [

                              Text(
                                "₹ ${data["totalAmount"]}",
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 6),

                                decoration: BoxDecoration(
                                  color: getStatusColor(status)
                                      .withOpacity(0.15),
                                  borderRadius: BorderRadius.circular(30),
                                ),

                                child: Row(
                                  children: [
                                    Icon(
                                      getStatusIcon(status),
                                      size: 16,
                                      color: getStatusColor(status),
                                    ),
                                    const SizedBox(width: 5),
                                    Text(
                                      status.toUpperCase(),
                                      style: TextStyle(
                                        color: getStatusColor(status),
                                        fontWeight: FontWeight.bold,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 10),

                          /// 📦 ITEMS INFO
                          Row(
                            children: [
                              const Icon(Icons.fastfood, size: 18),
                              const SizedBox(width: 6),
                              Text(
                                "${items.length} items",
                                style: const TextStyle(fontSize: 14),
                              ),
                            ],
                          ),

                          const SizedBox(height: 14),

                          /// ACTION BUTTONS
                          Row(
                            children: [

                              /// CONFIRM BUTTON
                              Expanded(
                                child: ElevatedButton.icon(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.green,
                                    padding: const EdgeInsets.symmetric(vertical: 10),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                  ),
                                  onPressed: () async {
                                    await provider.updateOrderStatus(
                                        order.id, "confirmed");
                                    fetchOrders();
                                  },
                                  icon: const Icon(Icons.check),
                                  label: const Text("Confirm"),
                                ),
                              ),

                              const SizedBox(width: 10),

                              /// DELIVER BUTTON
                              Expanded(
                                child: ElevatedButton.icon(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.blue,
                                    padding: const EdgeInsets.symmetric(vertical: 10),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                  ),
                                  onPressed: () async {
                                    await provider.updateOrderStatus(
                                        order.id, "delivered");
                                    fetchOrders();
                                  },
                                  icon: const Icon(Icons.local_shipping),
                                  label: const Text("Deliver"),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                ),
    );
  }
}