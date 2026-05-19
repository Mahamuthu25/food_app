import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:foodie_app/features/admin/presentation/screens/admin_screen.dart';
import 'package:foodie_app/features/auth/presentation/screens/phone_login_screen.dart';
import 'package:foodie_app/features/favorites/presentation/screens/favorites_screen.dart';
import 'package:foodie_app/features/orders/presentation/screens/cart_screen.dart';
import 'package:foodie_app/features/orders/presentation/screens/order_history_screen.dart';
import 'package:provider/provider.dart';
import 'package:foodie_app/features/orders/presentation/provider/cart_provider.dart';
import '../../data/models/food_model.dart';
import '../widgets/food_item_card.dart';

class FoodScreen extends StatefulWidget {
  final bool isAdmin;

  const FoodScreen({super.key, required this.isAdmin});

  @override
  State<FoodScreen> createState() => _FoodScreenState();
}

class _FoodScreenState extends State<FoodScreen> {

  String searchText = "";
  final Color primaryColor = const Color(0xFF14B8A6);

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xFFF0FDFA),

      /// 🔝 APP BAR
      appBar: AppBar(
        backgroundColor: primaryColor,
        elevation: 0,
        title: const Text("Discover Food 🍔"),
        centerTitle: true,

        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            if (widget.isAdmin) {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => AdminScreen()),
              );
            } else {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => LoginScreen()),
              );
            }
          },
        ),

        actions: [

          /// 🛒 CART ICON WITH BADGE
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const CartScreen(),
                    ),
                  );
                },
              ),

              Positioned(
                right: 6,
                top: 6,
                child: Consumer<CartProvider>(
                  builder: (context, cart, child) {
                    return cart.cartItems.isEmpty
                        ? const SizedBox()
                        : Container(
                            padding: const EdgeInsets.all(4),
                            decoration: const BoxDecoration(
                              color: Colors.red,
                              shape: BoxShape.circle,
                            ),
                            child: Text(
                              cart.cartItems.length.toString(),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                              ),
                            ),
                          );
                  },
                ),
              )
            ],
          ),
        ],
      ),

      /// 📄 BODY
      body: Column(
        children: [

          /// 🔍 SEARCH BAR
          Padding(
            padding: const EdgeInsets.all(12),
            child: Container(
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
              child: TextField(
                decoration: const InputDecoration(
                  hintText: "Search delicious food...",
                  prefixIcon: Icon(Icons.search),
                  border: InputBorder.none,
                ),
                onChanged: (value) {
                  setState(() {
                    searchText = value.toLowerCase();
                  });
                },
              ),
            ),
          ),

          /// 📦 FOOD LIST
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('foods')
                  .snapshots(),

              builder: (context, snapshot) {

                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                  return const Center(
                    child: Text(
                      "No foods available",
                      style: TextStyle(color: Colors.grey),
                    ),
                  );
                }

                final docs = snapshot.data!.docs;

                final foods = docs
                    .map((doc) => FoodModel.fromMap(
                          doc.data() as Map<String, dynamic>,
                          doc.id,
                        ))
                    .toList();

                final filteredFoods = foods.where((food) {
                  return food.name.toLowerCase().contains(searchText);
                }).toList();

                return GridView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: filteredFoods.length,
                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 0.75,
                  ),
                  itemBuilder: (context, index) {
                    return FoodItemCard(food: filteredFoods[index]);
                  },
                );
              },
            ),
          ),
        ],
      ),

      /// 🔻 MODERN BOTTOM BAR
      bottomNavigationBar: Container(
        margin: const EdgeInsets.all(12),
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: primaryColor,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [

            /// CART
            IconButton(
              icon: const Icon(Icons.shopping_cart, color: Colors.white),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const CartScreen()),
                );
              },
            ),

            /// FAVORITES
            IconButton(
              icon: const Icon(Icons.favorite, color: Colors.white),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => FavoritesScreen()),
                );
              },
            ),

            /// ORDERS
            IconButton(
              icon: const Icon(Icons.history, color: Colors.white),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const OrderHistoryScreen(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}