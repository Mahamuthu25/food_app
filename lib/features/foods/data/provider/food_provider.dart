import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/food_model.dart';

class FoodProvider extends ChangeNotifier {

  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  List<FoodModel> _foods = [];
  bool _isLoading = false;
  String? _error;

  /// Getters
  List<FoodModel> get foods => _foods;
  bool get isLoading => _isLoading;
  String? get error => _error;

  /// Fetch foods (one-time)
  Future<void> fetchFoods() async {

    _isLoading = true;
    _error = null;
    notifyListeners();

    try {

      final snapshot = await firestore.collection("foods").get();

      _foods = snapshot.docs.map((doc) {
        return FoodModel.fromMap(doc.data(), doc.id);
      }).toList();

    } catch (e) {
      _error = "Failed to load foods";
      debugPrint("Error: $e");
    }

    _isLoading = false;
    notifyListeners();
  }

  /// Real-time listener (Advanced - optional)
  void listenToFoods() {

    _isLoading = true;
    notifyListeners();

    firestore.collection("foods").snapshots().listen((snapshot) {

      _foods = snapshot.docs.map((doc) {
        return FoodModel.fromMap(doc.data(), doc.id);
      }).toList();

      _isLoading = false;
      notifyListeners();

    }, onError: (e) {
      _error = "Realtime error";
      _isLoading = false;
      notifyListeners();
    });
  }
}