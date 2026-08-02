import 'package:flutter/material.dart';

import '../services/session_service.dart';

import 'role_selection_screen.dart';
import 'home_screen.dart';
import 'vote_screen.dart';

class LoadingScreen extends StatefulWidget {
  const LoadingScreen({super.key});

  @override
  State<LoadingScreen> createState() =>
      _LoadingScreenState();
}

class _LoadingScreenState
    extends State<LoadingScreen> {

  @override
  void initState() {
    super.initState();

    checkLogin();
  }

  Future<void> checkLogin() async {

    bool loggedIn =
        await SessionService.isLoggedIn();

    if (!mounted) return;

    if (!loggedIn) {

      Navigator.pushReplacement(

        context,

        MaterialPageRoute(

          builder: (context) =>
              const RoleSelectionScreen(),
        ),
      );

      return;
    }

    String role =
        await SessionService.getRole();

    String voterId =
        await SessionService.getVoterId();

    if (!mounted) return;

    if (role == "admin") {

      Navigator.pushReplacement(

        context,

        MaterialPageRoute(

          builder: (context) =>
              const HomeScreen(),
        ),
      );
    }

    else {

      Navigator.pushReplacement(

        context,

        MaterialPageRoute(

          builder: (context) =>

              VoteScreen(
                voterId: voterId,
              ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    return const Scaffold(

      backgroundColor:
          Color(0xFF081428),

      body: Center(

        child: CircularProgressIndicator(
          color: Colors.deepPurple,
        ),
      ),
    );
  }
}