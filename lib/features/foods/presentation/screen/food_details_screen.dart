import 'package:flutter/material.dart';
import 'package:foodie_app/features/foods/presentation/screen/food_screen.dart';
import 'package:foodie_app/features/orders/data/models/cart_model.dart';
import '../../data/models/food_model.dart';
import 'package:provider/provider.dart';
import '../../../orders/presentation/provider/cart_provider.dart';
import '../../../favorites/presentation/provider/favorite_provider.dart';

class FoodDetailScreen extends StatefulWidget {
  final FoodModel food;

  const FoodDetailScreen({super.key, required this.food});

  @override
  State<FoodDetailScreen> createState() => _FoodDetailScreenState();
}

class _FoodDetailScreenState extends State<FoodDetailScreen> {

  int quantity = 1;

  final Color primaryColor = const Color(0xFF14B8A6);

  @override
  Widget build(BuildContext context) {

    final food = widget.food;
    final cartProvider = Provider.of<CartProvider>(context);

    double totalPrice = food.price * quantity;
    bool isFavorite = false; // 🔥 state

    return Scaffold(
      backgroundColor: const Color(0xFFF0FDFA),

      body: Column(
        children: [

          /// 🔝 IMAGE + TOP BAR
          Stack(
            children: [

              Image.network(
                food.image,
                height: 260,
                width: double.infinity,
                fit: BoxFit.cover,
              ),

              Positioned(
                top: 40,
                left: 10,
                child: CircleAvatar(
                  backgroundColor: Colors.white,
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
              ),

              /// ❤️ FAVORITE
              Positioned(
                top: 40,
                right: 10,
                child: CircleAvatar(
                  backgroundColor: Colors.white,
                  child: IconButton(
  icon: Icon(
    isFavorite ? Icons.favorite : Icons.favorite_border,
    color: Colors.red,
  ),
  onPressed: () {

    setState(() {
      isFavorite = !isFavorite; // 🔥 toggle
    });

    Provider.of<FavoriteProvider>(context, listen: false)
        .addToFavorites(food);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          isFavorite
              ? "Added to Favorites ❤️"
              : "Removed from Favorites 💔",
        ),
      ),
    );
  },
),
                ),
              ),
            ],
          ),

          /// 📄 DETAILS
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(25),
                ),
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  /// NAME
                  Text(
                    food.name,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  /// PRICE
                  Text(
                    "₹ ${food.price}",
                    style: TextStyle(
                      fontSize: 18,
                      color: primaryColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const SizedBox(height: 10),

                  /// DESCRIPTION
                  const Text(
                    "Description",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),

                  const SizedBox(height: 6),

                  Expanded(
                    child: SingleChildScrollView(
                      child: Text(
                        "${food.description}\n\n"
                        "Freshly prepared with high-quality ingredients. "
                        "Served hot and delicious every time!",
                        style: const TextStyle(color: Colors.black87),
                      ),
                    ),
                  ),

                  /// QUANTITY + TOTAL
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [

                      /// QUANTITY STEPPER
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: Colors.grey.shade100,
                        ),
                        child: Row(
                          children: [
                            IconButton(
                              onPressed: () {
                                if (quantity > 1) {
                                  setState(() => quantity--);
                                }
                              },
                              icon: const Icon(Icons.remove),
                            ),

                            Text(
                              quantity.toString(),
                              style: const TextStyle(fontSize: 16),
                            ),

                            IconButton(
                              onPressed: () {
                                setState(() => quantity++);
                              },
                              icon: const Icon(Icons.add),
                            ),
                          ],
                        ),
                      ),

                      /// TOTAL
                      Text(
                        "₹ $totalPrice",
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 15),

                  /// ADD TO CART BUTTON
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {

                        cartProvider.addItem(
                          CartItem(
                            id: food.id,
                            name: food.name,
                            image: food.image,
                            price: food.price,
                            quantity: quantity,
                          ),
                        );

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => FoodScreen(isAdmin: false),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryColor,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: const Text("Add to Cart"),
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