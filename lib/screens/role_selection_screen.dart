import 'package:flutter/material.dart';

import 'admin_login_screen.dart';
import 'voter_login_screen.dart';

class RoleSelectionScreen extends StatelessWidget {
  const RoleSelectionScreen({super.key});

  Widget buildRoleButton({
    required BuildContext context,
    required String title,
    required IconData icon,
    required Widget screen,
    required Color color,
  }) {

    return Padding(
      padding: const EdgeInsets.only(bottom: 30),

      child: SizedBox(
        width: double.infinity,
        height: 90,

        child: ElevatedButton.icon(

          style: ElevatedButton.styleFrom(
            backgroundColor: color,

            shape: RoundedRectangleBorder(
              borderRadius:
                  BorderRadius.circular(25),
            ),
          ),

          icon: Icon(
            icon,
            size: 35,
          ),

          label: Text(
            title,

            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),

          onPressed: () {

            Navigator.push(
              context,

              MaterialPageRoute(
                builder: (context) => screen,
              ),
            );
          },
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
        title: const Text(
          "BlockVote",
        ),

        backgroundColor:
            Colors.deepPurple,
      ),

      body: Padding(

        padding: const EdgeInsets.all(25),

        child: Column(

          mainAxisAlignment:
              MainAxisAlignment.center,

          children: [

            const Icon(
              Icons.how_to_vote,
              size: 120,
              color: Colors.deepPurple,
            ),

            const SizedBox(height: 40),

            const Text(

              "Blockchain Voting System",

              textAlign: TextAlign.center,

              style: TextStyle(

                color: Colors.white,

                fontSize: 30,

                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(height: 60),

            buildRoleButton(

              context: context,

              title: "ADMIN",

              icon: Icons.admin_panel_settings,

              screen:
                  const AdminLoginScreen(),

              color: Colors.deepPurple,
            ),

            buildRoleButton(

              context: context,

              title: "VOTER",

              icon: Icons.person,

              screen:
                  const VoterLoginScreen(),

              color: Colors.green,
            ),
          ],
        ),
      ),
    );
  }
}