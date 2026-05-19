import 'package:flutter/material.dart';
import 'package:foodie_app/features/auth/presentation/screens/phone_login_screen.dart';
import 'package:provider/provider.dart';
import 'package:foodie_app/features/auth/presentation/provider/auth_provider.dart';


class SignupScreen extends StatelessWidget {

  SignupScreen({super.key});

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  final _formKey = GlobalKey<FormState>(); // ✅ VALIDATION KEY

  final Color primaryColor = const Color(0xFF14B8A6);

  @override
  Widget build(BuildContext context) {

    final auth = Provider.of<AuthProvider>(context);

    InputDecoration inputStyle(String label, IconData icon) {
      return InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: primaryColor),
        filled: true,
        fillColor: Colors.grey.shade100,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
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

        child: Center(
          child: SingleChildScrollView(
            child: Container(
              margin: const EdgeInsets.all(20),
              padding: const EdgeInsets.all(22),

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    blurRadius: 12,
                    color: Colors.black.withOpacity(0.08),
                  )
                ],
              ),

              child: Form( // ✅ FORM START
                key: _formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [

                    /// 👤 ICON
                    CircleAvatar(
                      radius: 30,
                      backgroundColor: primaryColor.withOpacity(0.1),
                      child: Icon(Icons.person_add, size: 30, color: primaryColor),
                    ),

                    const SizedBox(height: 12),

                    /// TITLE
                    Text(
                      "Create Account",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: primaryColor,
                      ),
                    ),

                    const SizedBox(height: 6),

                    const Text(
                      "Signup to get started",
                      style: TextStyle(color: Colors.grey),
                    ),

                    const SizedBox(height: 20),

                    /// 📧 EMAIL
                    TextFormField(
                      controller: emailController,
                      decoration: inputStyle("Email", Icons.email),

                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Email is required";
                        }

                        if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$')
                            .hasMatch(value)) {
                          return "Enter valid email";
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: 15),

                    /// 🔒 PASSWORD
                    TextFormField(
                      controller: passwordController,
                      obscureText: true,
                      decoration: inputStyle("Password", Icons.lock),

                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Password is required";
                        }

                        if (value.length < 8) {
                          return "Minimum 8 characters required";
                        }

                        if (!RegExp(r'[A-Z]').hasMatch(value)) {
                          return "Must contain 1 uppercase letter";
                        }

                        if (!RegExp(r'[0-9]').hasMatch(value)) {
                          return "Must contain 1 number";
                        }

                        if (!RegExp(r'[!@#$%^&*(),.?":{}|<>]')
                            .hasMatch(value)) {
                          return "Must contain 1 special character";
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: 20),

                    /// 🚀 SIGNUP BUTTON
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () async {

                          if (_formKey.currentState!.validate()) { // ✅ VALIDATE

                            await auth.signUp(
                              emailController.text.trim(),
                              passwordController.text.trim(),
                              context,
                            );

                            emailController.clear();
                            passwordController.clear();

                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => LoginScreen(),
                              ),
                            );
                          }

                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryColor,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text("Signup"),
                      ),
                    ),

                    const SizedBox(height: 12),

                    /// 🔁 LOGIN LINK
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text("Already have account? "),
                        GestureDetector(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          child: Text(
                            "Login",
                            style: TextStyle(
                              color: primaryColor,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ), // ✅ FORM END
            ),
          ),
        ),
      ),
    );
  }
}