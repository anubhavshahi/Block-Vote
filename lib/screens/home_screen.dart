import 'package:flutter/material.dart';

import 'register_voter_screen.dart';
import 'register_party_screen.dart';
import 'login_screen.dart';
import 'results_screen.dart';

import 'blockchain_screen.dart';
import 'blockchain_status_screen.dart';
import 'view_voters_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Widget buildButton({
    required BuildContext context,

    required String title,

    required IconData icon,

    required Widget screen,

    required Color color,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 25),

      child: SizedBox(
        width: double.infinity,
        height: 90,

        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: color,

            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(25),
            ),
          ),

          onPressed: () {
            Navigator.push(
              context,

              MaterialPageRoute(builder: (context) => screen),
            );
          },

          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,

            children: [
              Icon(icon, size: 34),

              const SizedBox(width: 18),

              Text(
                title,

                style: const TextStyle(
                  fontSize: 22,

                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void showAdminDialog(BuildContext context) {
    final TextEditingController passwordController = TextEditingController();

    showDialog(
      context: context,

      builder: (context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF081428),

          title: const Text(
            "Admin Access",

            style: TextStyle(color: Colors.white),
          ),

          content: TextField(
            controller: passwordController,

            obscureText: true,

            style: const TextStyle(color: Colors.white),

            decoration: const InputDecoration(
              hintText: "Enter Admin Password",

              hintStyle: TextStyle(color: Colors.white70),
            ),
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },

              child: const Text("Cancel"),
            ),

            ElevatedButton(
              onPressed: () {
                if (passwordController.text == "admin123") {
                  Navigator.pop(context);

                  Navigator.push(
                    context,

                    MaterialPageRoute(builder: (context) => const AdminPanel()),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      backgroundColor: Colors.red,

                      content: Text("Invalid Admin Password"),
                    ),
                  );
                }
              },

              child: const Text("Login"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF001233),

      appBar: AppBar(
        title: const Text("BlockVote"),

        backgroundColor: Colors.deepPurple,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(25),

        child: Column(
          children: [
            const SizedBox(height: 20),

            const Icon(Icons.how_to_vote, size: 110, color: Colors.deepPurple),

            const SizedBox(height: 40),

            buildButton(
              context: context,

              title: "Register Voter",

              icon: Icons.person_add,

              screen: const RegisterVoterScreen(),

              color: Colors.deepPurple,
            ),

            buildButton(
              context: context,

              title: "Register Party",

              icon: Icons.groups,

              screen: const RegisterPartyScreen(),

              color: Colors.deepPurple,
            ),

            buildButton(
              context: context,

              title: "Secure Login",

              icon: Icons.login,

              screen: const LoginScreen(),

              color: Colors.deepPurple,
            ),

            buildButton(
              context: context,

              title: "View Results",

              icon: Icons.bar_chart,

              screen: const ResultsScreen(),

              color: Colors.deepPurple,
            ),

            const SizedBox(height: 30),

            const Divider(color: Colors.white30),

            const SizedBox(height: 20),

            const Text(
              "ADMIN ACCESS",

              style: TextStyle(
                color: Colors.white70,

                fontSize: 18,

                fontWeight: FontWeight.bold,

                letterSpacing: 2,
              ),
            ),

            const SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              height: 70,

              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black87,

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),

                onPressed: () {
                  showAdminDialog(context);
                },

                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,

                  children: [
                    Icon(Icons.admin_panel_settings, size: 30),

                    SizedBox(width: 15),

                    Text(
                      "Admin Panel",

                      style: TextStyle(
                        fontSize: 22,

                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class AdminPanel extends StatelessWidget {
  const AdminPanel({super.key});

  Widget buildAdminButton({
    required BuildContext context,

    required String title,

    required IconData icon,

    required Widget screen,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),

      child: SizedBox(
        width: double.infinity,
        height: 80,

        child: ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: Colors.deepPurple),

          onPressed: () {
            Navigator.push(
              context,

              MaterialPageRoute(builder: (context) => screen),
            );
          },

          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,

            children: [
              Icon(icon, size: 30),

              const SizedBox(width: 15),

              Text(
                title,

                style: const TextStyle(
                  fontSize: 20,

                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF081428),

      appBar: AppBar(
        title: const Text("Admin Panel"),

        backgroundColor: Colors.deepPurple,
      ),

      body: Padding(
        padding: const EdgeInsets.all(25),

        child: Column(
          children: [
            const SizedBox(height: 20),

            buildAdminButton(
              context: context,

              title: "Blockchain Ledger",

              icon: Icons.account_tree,

              screen: const BlockchainScreen(),
            ),

            buildAdminButton(
              context: context,

              title: "Blockchain Security",

              icon: Icons.security,

              screen: const BlockchainStatusScreen(),
            ),

            buildAdminButton(
              context: context,

              title: "View Voters",

              icon: Icons.list,

              screen: const ViewVotersScreen(),
            ),
          ],
        ),
      ),
    );
  }
}
