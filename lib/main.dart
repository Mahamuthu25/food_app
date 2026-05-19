import 'package:flutter/material.dart';
import 'package:foodie_app/features/auth/presentation/screens/role_selection_screen.dart';
import 'package:foodie_app/features/favorites/presentation/provider/favorite_provider.dart';
import 'package:foodie_app/features/orders/presentation/provider/cart_provider.dart';
import 'package:foodie_app/features/orders/presentation/provider/order_provider.dart';
import 'package:foodie_app/features/splash/presentation/splash_screen.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'features/auth/presentation/provider/auth_provider.dart'as app_provider;
import 'features/foods/data/provider/food_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } catch (e) {
    print("Firebase Init Error: $e");
  }

  runApp(MyAppWrapper());
}

class MyAppWrapper extends StatelessWidget {
  const MyAppWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [

        // auth provider
        ChangeNotifierProvider(
  create: (_) => app_provider.AuthProvider(),

),
  //food provider
ChangeNotifierProvider(
  create: (_) => FoodProvider(),
),

// order provider
 ChangeNotifierProvider(create: (_) => OrderProvider()),

 //cart provider
 ChangeNotifierProvider(create: (_) => CartProvider()),

 //favorite provider
 ChangeNotifierProvider(create: (_) => FavoriteProvider()),
      ],
      child: const MyApp(),
    );
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      
      debugShowCheckedModeBanner: false,
      
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/login': (context) =>  RoleSelectionScreen(),
      },

      // 🎨 THEME DESIGN
      theme: ThemeData(
        primaryColor: const Color(0xFFFF6B00),
        scaffoldBackgroundColor: Colors.white,

        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFFF6B00),
          centerTitle: true,
          elevation: 0,
        ),

        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFFF6B00),
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),

        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.grey.shade100,

          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),

          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),

          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(
              color: Color(0xFFFF6B00),
              width: 2,
            ),
          ),
        ),
      ),

      // 🔐 AUTH STATE HANDLING
    );
  }
}