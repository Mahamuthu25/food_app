import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AuthProvider extends ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // 🔥 SIGN UP
  Future<void> signUp(
    String email, String password, BuildContext context) async {
  try {
    UserCredential userCredential =
        await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    // 🔥 Save to Firestore
    await FirebaseFirestore.instance
        .collection('users')
        .doc(userCredential.user!.uid)
        .set({
      'email': email,
      'uid': userCredential.user!.uid,
      'createdAt': DateTime.now(),
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Signup Success")),
    );

  } catch (e) {
    if (e is FirebaseAuthException) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.message ?? "Error")),
      );
    }
  }
}

  // 🔥 LOGIN
 Future<bool> login(String email,String password,BuildContext context) async {

  try{

    await FirebaseAuth.instance.signInWithEmailAndPassword(
      email: email,
      password: password,
    );

    return true;

  }catch(e){

    print(e);
    return false;

  }

}
Future<void> logout(BuildContext context) async {
  await _auth.signOut();

  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text("Logged out")),
  );
}
}