import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:foodie_app/features/admin/presentation/screens/admin_orders_screen.dart';
import 'package:foodie_app/features/auth/presentation/screens/role_selection_screen.dart';
import 'package:foodie_app/features/foods/presentation/screen/food_screen.dart';

class AdminScreen extends StatefulWidget {
  const AdminScreen({super.key});

  @override
  State<AdminScreen> createState() => _AdminScreenState();
}

class _AdminScreenState extends State<AdminScreen> {

  final nameController = TextEditingController();
  final priceController = TextEditingController();
  final descriptionController = TextEditingController();
  final imageUrlController = TextEditingController();

  bool isLoading = false;

  final Color primaryColor = const Color(0xFF14B8A6);

  InputDecoration customInput(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon, color: primaryColor),
      filled: true,
      fillColor: Colors.grey.shade100,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
    );
  }

  Future<void> addFood() async {
    if (nameController.text.isEmpty ||
        priceController.text.isEmpty ||
        descriptionController.text.isEmpty ||
        imageUrlController.text.isEmpty) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Fill all fields")),
      );
      return;
    }

    setState(() => isLoading = true);

    try {
      await FirebaseFirestore.instance.collection("foods").add({
        "name": nameController.text,
        "price": double.tryParse(priceController.text) ?? 0,
        "description": descriptionController.text,
        "image": imageUrlController.text,
      });

      nameController.clear();
      priceController.clear();
      descriptionController.clear();
      imageUrlController.clear();

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => FoodScreen(isAdmin: true)),
      );

    } finally {
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xFFF0FDFA),

      appBar: AppBar(
        backgroundColor: primaryColor,
        title: const Text("Admin Panel"),
        centerTitle: true,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const RoleSelectionScreen()),
            );
          },
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            /// HEADER
            const Text(
              "Add New Food 🍔",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            /// FORM CARD
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.shade200,
                    blurRadius: 8,
                  )
                ],
              ),
              child: Column(
                children: [

                  TextField(
                    controller: nameController,
                    decoration: customInput("Food Name", Icons.fastfood),
                  ),

                  const SizedBox(height: 15),

                  TextField(
                    controller: priceController,
                    keyboardType: TextInputType.number,
                    decoration: customInput("Price", Icons.currency_rupee),
                  ),

                  const SizedBox(height: 15),

                  TextField(
                    controller: descriptionController,
                    decoration: customInput("Description", Icons.description),
                  ),

                  const SizedBox(height: 15),

                  TextField(
                    controller: imageUrlController,
                    decoration: customInput("Image URL", Icons.image),
                  ),

                  const SizedBox(height: 20),

                  /// ADD BUTTON
                  isLoading
                      ? const CircularProgressIndicator()
                      : SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: addFood,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: primaryColor,
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: const Text("Add Food"),
                          ),
                        ),

                  const SizedBox(height: 12),

                  /// VIEW ORDERS BUTTON
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const AdminOrdersScreen(),
                          ),
                        );
                      },
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: primaryColor),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        "View Orders",
                        style: TextStyle(color: primaryColor),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            /// LIST HEADER
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "All Foods",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),

            const SizedBox(height: 10),

            /// FOOD LIST
            StreamBuilder(
              stream: FirebaseFirestore.instance.collection("foods").snapshots(),
              builder: (context, snapshot) {

                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }

                final docs = snapshot.data!.docs;

                return ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: docs.length,
                  itemBuilder: (context, index) {

                    final data = docs[index];
                    final food = data.data();

                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.shade200,
                            blurRadius: 6,
                          )
                        ],
                      ),
                      child: Row(
                        children: [

                          /// IMAGE
                          ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.network(
                              food["image"],
                              height: 60,
                              width: 60,
                              fit: BoxFit.cover,
                            ),
                          ),

                          const SizedBox(width: 10),

                          /// DETAILS
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  food["name"],
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text("₹${food["price"]}"),
                              ],
                            ),
                          ),

                          /// ACTIONS
                  IconButton(
  icon: const Icon(Icons.edit, color: Colors.blue),
  onPressed: () {

    final nameController =
        TextEditingController(text: food["name"]);
    final priceController =
        TextEditingController(text: food["price"].toString());
    final descController =
        TextEditingController(text: food["description"]);
    final imageController =
        TextEditingController(text: food["image"]);

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          title: const Text("Edit Food"),

          content: SingleChildScrollView(
            child: Column(
              children: [

                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(
                    labelText: "Food Name",
                  ),
                ),

                const SizedBox(height: 10),

                TextField(
                  controller: priceController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: "Price",
                  ),
                ),

                const SizedBox(height: 10),

                TextField(
                  controller: descController,
                  decoration: const InputDecoration(
                    labelText: "Description",
                  ),
                ),

                const SizedBox(height: 10),

                TextField(
                  controller: imageController,
                  decoration: const InputDecoration(
                    labelText: "Image URL",
                  ),
                ),
              ],
            ),
          ),

          actions: [

            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            ),

            ElevatedButton(
              onPressed: () async {

                await FirebaseFirestore.instance
                    .collection("foods")
                    .doc(data.id)   // ⚠️ IMPORTANT
                    .update({
                  "name": nameController.text,
                  "price": double.tryParse(priceController.text) ?? 0,
                  "description": descController.text,
                  "image": imageController.text,
                });

                Navigator.pop(context);

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Food Updated ✅")),
                );
              },
              child: const Text("Update"),
            ),
          ],
        );
      },
    );
  },
),

                         IconButton(
  icon: const Icon(Icons.delete, color: Colors.red),
  onPressed: () {

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          title: const Text("Delete Food"),
          content: const Text(
            "Are you sure you want to delete this item?",
          ),

          actions: [

            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            ),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
              ),
              onPressed: () async {

                await FirebaseFirestore.instance
                    .collection("foods")
                    .doc(data.id)   // ⚠️ IMPORTANT
                    .delete();

                Navigator.pop(context);

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Food Deleted 🗑")),
                );
              },
              child: const Text("Delete"),
            ),
          ],
        );
      },
    );
  },
),
                        ],
                      ),
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}