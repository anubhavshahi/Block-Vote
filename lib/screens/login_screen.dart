import 'package:flutter/material.dart';

import 'face_verification_screen.dart';
import '../services/storage_service.dart';

class LoginScreen extends StatefulWidget {

  const LoginScreen({
    super.key,
  });

  @override
  State<LoginScreen> createState() =>
      _LoginScreenState();
}

class _LoginScreenState
    extends State<LoginScreen> {

  final TextEditingController
      voterIdController =
          TextEditingController();

  final TextEditingController
      passwordController =
          TextEditingController();

  Future<void> login() async {

    if (voterIdController.text.isEmpty ||
        passwordController.text.isEmpty) {

      ScaffoldMessenger.of(context)
          .showSnackBar(

        const SnackBar(
          content: Text(
            "Please fill all fields",
          ),
        ),
      );

      return;
    }

    String voterId =
        voterIdController.text;

    await StorageService.saveLoginSession(
      voterId,
    );

    if (!mounted) return;

    Navigator.pushReplacement(
      context,

      MaterialPageRoute(
        builder: (context) =>
            FaceVerificationScreen(
          voterId: voterId,
        ),
      ),
    );
  }

  Widget buildTextField({

    required TextEditingController
        controller,

    required String hint,

    bool obscure = false,

  }) {

    return Padding(

      padding: const EdgeInsets.only(
        bottom: 20,
      ),

      child: TextField(

        controller: controller,

        obscureText: obscure,

        decoration: InputDecoration(

          hintText: hint,

          filled: true,

          fillColor: Colors.white10,

          border: OutlineInputBorder(

            borderRadius:
                BorderRadius.circular(
              20,
            ),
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

      body: Padding(

        padding: const EdgeInsets.all(
          25,
        ),

        child: Column(

          mainAxisAlignment:
              MainAxisAlignment.center,

          children: [

            const Icon(

              Icons.account_circle,

              size: 120,

              color: Colors.deepPurple,
            ),

            const SizedBox(
              height: 40,
            ),

            buildTextField(

              controller:
                  voterIdController,

              hint:
                  "Enter Voter ID",
            ),

            buildTextField(

              controller:
                  passwordController,

              hint:
                  "Enter Password",

              obscure: true,
            ),

            const SizedBox(
              height: 20,
            ),

            SizedBox(

              width: double.infinity,

              height: 60,

              child: ElevatedButton(

                style:
                    ElevatedButton.styleFrom(

                  backgroundColor:
                      Colors.deepPurple,
                ),

                onPressed: login,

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