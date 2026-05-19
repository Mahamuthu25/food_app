import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../foods/data/models/food_model.dart';

class FavoriteProvider extends ChangeNotifier {

  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  Future<void> addToFavorites(FoodModel food) async {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      print("❌ User not logged in");
      return;
    }

    try {
      await firestore
          .collection("users")
          .doc(user.uid)
          .collection("favorites")
          .doc(food.id) // same food overwrite (no duplicate)
          .set({
        "foodId": food.id,
        "name": food.name,
        "price": food.price,
        "image": food.image,
        "addedAt": Timestamp.now(),
      });

      print("✅ Added to favorites");
    } catch (e) {
      print("❌ Error: $e");
    }
  }
  List<Map<String, dynamic>> favoriteItems = [];

Future<void> fetchFavorites() async {
  final user = FirebaseAuth.instance.currentUser;

  if (user == null) return;

  final snapshot = await firestore
      .collection("users")
      .doc(user.uid)
      .collection("favorites")
      .get();

  favoriteItems = snapshot.docs.map((doc) => doc.data()).toList();

  notifyListeners();
}
}