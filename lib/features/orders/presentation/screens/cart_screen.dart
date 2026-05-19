import 'package:flutter/material.dart';
import 'package:foodie_app/features/foods/presentation/screen/food_screen.dart';
import 'package:foodie_app/features/orders/presentation/provider/order_provider.dart';
import 'package:provider/provider.dart';
import '../../data/models/order_model.dart';
import '../provider/cart_provider.dart';
import 'package:firebase_auth/firebase_auth.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final orderProvider = Provider.of<OrderProvider>(context);
    final cartProvider = Provider.of<CartProvider>(context);

    final Color primaryColor = const Color(0xFF14B8A6);

    return Scaffold(
      backgroundColor: const Color(0xFFF0FDFA),

      appBar: AppBar(
        backgroundColor: primaryColor,
        title: const Text("Your Cart 🛒"),
        centerTitle: true,
      ),

      body: cartProvider.cartItems.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.shopping_cart_outlined,
                      size: 70, color: Colors.grey),
                  SizedBox(height: 10),
                  Text(
                    "Your cart is empty",
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            )

          : Column(
              children: [

                /// 🛒 CART LIST
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: cartProvider.cartItems.length,
                    itemBuilder: (context, index) {

                      final food = cartProvider.cartItems[index];
                      double totalPrice = food.price * food.quantity;

                      return Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.all(10),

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

                        child: Row(
                          children: [

                            /// IMAGE
                            ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.network(
                                food.image,
                                width: 70,
                                height: 70,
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
                                    food.name,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),

                                  const SizedBox(height: 4),

                                  Text("₹ $totalPrice",
                                      style: const TextStyle(
                                          color: Colors.green)),

                                  const SizedBox(height: 6),

                                  /// 🔢 QUANTITY CONTROLLER
                                  Row(
                                    children: [

                                      IconButton(
                                        onPressed: () {
                                          cartProvider.decreaseQuantity(food);
                                        },
                                        icon: const Icon(Icons.remove),
                                      ),

                                      Text(food.quantity.toString()),

                                      IconButton(
                                        onPressed: () {
                                          cartProvider.increaseQuantity(food);
                                        },
                                        icon: const Icon(Icons.add),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),

                            /// DELETE
                            IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () {
                                cartProvider.removeItem(food.id);
                              },
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),

                /// 🔥 BOTTOM CHECKOUT BAR
                SafeArea(
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          blurRadius: 8,
                          color: Colors.grey.shade300,
                        )
                      ],
                    ),

                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [

                        /// TOTAL
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [

                            const Text(
                              "Total",
                              style: TextStyle(fontSize: 16),
                            ),

                            Text(
                              "₹${cartProvider.totalPrice}",
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 12),

                        /// PLACE ORDER BUTTON
                        orderProvider.isLoading
                            ? const CircularProgressIndicator()
                            : SizedBox(
                                width: double.infinity,
                                child: ElevatedButton(
                                  onPressed: () async {

                                    final user =
                                        FirebaseAuth.instance.currentUser;

                                    if (user == null) {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        const SnackBar(
                                            content:
                                                Text("User not logged in")),
                                      );
                                      return;
                                    }

                                    final order = OrderModel(
                                      userId: user.uid,
                                      totalPrice: cartProvider.totalPrice,
                                      items:
                                          cartProvider.cartItems.map((item) {
                                        return {
                                          "id": item.id,
                                          "name": item.name,
                                          "image": item.image,
                                          "price": item.price,
                                          "quantity": item.quantity,
                                        };
                                      }).toList(),
                                      status: "pending",
                                      orderDate: DateTime.now(),
                                    );

                                    await orderProvider.placeOrder(order);

                                    cartProvider.clearCart();

                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                          content: Text(
                                              "Order Placed Successfully")),
                                    );

                                    Navigator.pushReplacement(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) =>
                                            FoodScreen(isAdmin: false),
                                      ),
                                    );
                                  },

                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: primaryColor,
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 16),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(14),
                                    ),
                                  ),

                                  child: const Text("Place Order"),
                                ),
                              ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}