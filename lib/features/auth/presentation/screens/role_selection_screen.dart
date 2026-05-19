import 'package:flutter/material.dart';
import 'package:foodie_app/features/auth/presentation/screens/admin login.dart';
import 'package:foodie_app/features/auth/presentation/screens/phone_login_screen.dart';
import 'package:foodie_app/features/delivery/presentation/screens/delivery_login_screen.dart'; // ✅ NEW

class RoleSelectionScreen extends StatelessWidget {
  const RoleSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final Color primaryColor = const Color(0xFF14B8A6);

    Widget buildCard({
      required String title,
      required String subtitle,
      required IconData icon,
      required Color color,
      required VoidCallback onTap,
    }) {
      return GestureDetector(
        onTap: onTap,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(18),
          margin: const EdgeInsets.only(bottom: 18),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.06),
                blurRadius: 10,
                offset: const Offset(0, 4),
              )
            ],
          ),
          child: Row(
            children: [

              /// ICON
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, size: 28, color: color),
              ),

              const SizedBox(width: 15),

              /// TEXT
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: TextStyle(
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),

              Icon(Icons.arrow_forward_ios,
                  size: 16, color: Colors.grey.shade500),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              primaryColor,
              const Color(0xFF0D9488),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),

        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [

                const SizedBox(height: 20),

                /// LOGO
                CircleAvatar(
                  radius: 35,
                  backgroundColor: Colors.white.withOpacity(0.2),
                  child: const Icon(
                    Icons.fastfood,
                    size: 35,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 20),

                /// TITLE
                const Text(
                  "Welcome 👋",
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 6),

                const Text(
                  "Choose your role to continue",
                  style: TextStyle(color: Colors.white70),
                ),

                const SizedBox(height: 40),

                /// 🔥 CARDS
                Expanded(
                  child: Column(
                    children: [

                      /// ADMIN
                      buildCard(
                        title: "Admin",
                        subtitle: "Manage foods & orders",
                        icon: Icons.admin_panel_settings,
                        color: Colors.deepPurple,
                        onTap: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (_) => AdminLoginScreen(),
                            ),
                          );
                        },
                      ),

                      /// USER
                      buildCard(
                        title: "User",
                        subtitle: "Browse & order food",
                        icon: Icons.person,
                        color: Colors.teal,
                        onTap: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (_) => LoginScreen(),
                            ),
                          );
                        },
                      ),

                      /// 🚚 DELIVERY PARTNER (🔥 NEW)
                      buildCard(
                        title: "Delivery Partner",
                        subtitle: "Deliver orders & update status",
                        icon: Icons.delivery_dining,
                        color: Colors.orange,
                        onTap: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (_) => DeliveryLoginScreen(),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}