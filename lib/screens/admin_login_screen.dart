import 'package:flutter/material.dart';
import '../services/session_service.dart';
import 'home_screen.dart';

class AdminLoginScreen extends StatefulWidget {
  const AdminLoginScreen({super.key});

  @override
  State<AdminLoginScreen> createState() =>
      _AdminLoginScreenState();
}

class _AdminLoginScreenState
    extends State<AdminLoginScreen> {

  final TextEditingController
      usernameController =
      TextEditingController();

  final TextEditingController
      passwordController =
      TextEditingController();

  void loginAdmin() {

    String username =
        usernameController.text.trim();

    String password =
        passwordController.text.trim();

    if (username == "admin" &&
        password == "admin123") {
SessionService.saveLogin(
  role: "admin",
  voterId: "ADMIN",
);
      Navigator.pushReplacement(

        context,

        MaterialPageRoute(
          builder:
              (context) =>
                  const HomeScreen(),
        ),
      );
    }

    else {

      ScaffoldMessenger.of(context)
          .showSnackBar(

        const SnackBar(

          backgroundColor: Colors.red,

          content: Text(
            "Invalid Admin Credentials",
          ),
        ),
      );
    }
  }

  Widget buildField({
    required TextEditingController
        controller,
    required String hint,
    required IconData icon,
    bool obscure = false,
  }) {

    return Padding(

      padding:
          const EdgeInsets.only(
              bottom: 25),

      child: TextField(

        controller: controller,

        obscureText: obscure,

        style: const TextStyle(
          color: Colors.white,
        ),

        decoration: InputDecoration(

          hintText: hint,

          hintStyle:
              const TextStyle(
            color: Colors.white70,
          ),

          prefixIcon:
              Icon(icon),

          filled: true,

          fillColor:
              Colors.white10,

          border:
              OutlineInputBorder(

            borderRadius:
                BorderRadius.circular(
                    20),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
          const Color(0xFF081428),

      appBar: AppBar(

        title:
            const Text("Admin Login"),

        backgroundColor:
            Colors.deepPurple,
      ),

      body: Padding(

        padding:
            const EdgeInsets.all(25),

        child: Column(

          mainAxisAlignment:
              MainAxisAlignment.center,

          children: [

            const Icon(

              Icons.admin_panel_settings,

              size: 120,

              color: Colors.deepPurple,
            ),

            const SizedBox(height: 40),

            buildField(

              controller:
                  usernameController,

              hint:
                  "Enter Admin Username",

              icon: Icons.person,
            ),

            buildField(

              controller:
                  passwordController,

              hint:
                  "Enter Password",

              icon: Icons.lock,

              obscure: true,
            ),

            const SizedBox(height: 20),

            SizedBox(

              width: double.infinity,

              height: 60,

              child: ElevatedButton(

                style:
                    ElevatedButton.styleFrom(

                  backgroundColor:
                      Colors.deepPurple,
                ),

                onPressed:
                    loginAdmin,

                child: const Text(

                  "LOGIN",

                  style: TextStyle(
                    fontSize: 20,
                    fontWeight:
                        FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}