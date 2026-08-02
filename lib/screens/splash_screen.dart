import 'dart:async';

import 'package:flutter/material.dart';

import '../services/storage_service.dart';

import 'dashboard_screen.dart';
import 'home_screen.dart';

class SplashScreen extends StatefulWidget {

  const SplashScreen({
    super.key,
  });

  @override
  State<SplashScreen> createState() =>
      _SplashScreenState();
}

class _SplashScreenState
    extends State<SplashScreen> {

  @override
  void initState() {

    super.initState();

    startApp();
  }

  Future<void> startApp() async {

    await Future.delayed(
      const Duration(seconds: 3),
    );

    String? session =
        StorageService
            .getLoginSession();

    if (!mounted) return;

    if (session != null &&
        session.isNotEmpty) {

      Navigator.pushReplacement(

        context,

        MaterialPageRoute(

          builder: (context) =>
              DashboardScreen(
            voterId: session,
          ),
        ),
      );

    } else {

      Navigator.pushReplacement(

        context,

        MaterialPageRoute(

          builder: (context) =>
              const HomeScreen(),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
          const Color(0xFF081428),

      body: Center(

        child: Column(

          mainAxisAlignment:
              MainAxisAlignment.center,

          children: [

            Container(

              padding:
                  const EdgeInsets.all(
                25,
              ),

              decoration: BoxDecoration(

                color:
                    Colors.deepPurple,

                borderRadius:
                    BorderRadius.circular(
                  30,
                ),
              ),

              child: const Icon(

                Icons.how_to_vote,

                size: 100,

                color: Colors.white,
              ),
            ),

            const SizedBox(height: 40),

            const Text(

              "BlockVote",

              style: TextStyle(

                color: Colors.white,

                fontSize: 42,

                fontWeight:
                    FontWeight.bold,

                letterSpacing: 2,
              ),
            ),

            const SizedBox(height: 15),

            const Text(

              "Blockchain Biometric Voting",

              style: TextStyle(

                color: Colors.white70,

                fontSize: 18,
              ),
            ),

            const SizedBox(height: 50),

            const CircularProgressIndicator(
              color: Colors.deepPurple,
            ),
          ],
        ),
      ),
    );
  }
}