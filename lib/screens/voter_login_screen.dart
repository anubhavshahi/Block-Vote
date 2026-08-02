import 'package:flutter/material.dart';
import '../services/session_service.dart';
import '../services/storage_service.dart';
import 'vote_screen.dart';

class VoterLoginScreen extends StatefulWidget {
  const VoterLoginScreen({super.key});

  @override
  State<VoterLoginScreen> createState() =>
      _VoterLoginScreenState();
}

class _VoterLoginScreenState
    extends State<VoterLoginScreen> {

  final TextEditingController
      voterIdController =
      TextEditingController();

  void loginVoter() {

    String voterId =
        voterIdController.text.trim();

    List voters =
        StorageService.getAllVoters();

    bool exists = voters.any(

      (voter) =>

          voter["voterId"] ==
              voterId,
    );

    if (exists) {
SessionService.saveLogin(
  role: "voter",
  voterId: voterId,
);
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

    else {

      ScaffoldMessenger.of(context)
          .showSnackBar(

        const SnackBar(

          backgroundColor: Colors.red,

          content: Text(
            "Voter ID Not Found",
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
          const Color(0xFF081428),

      appBar: AppBar(

        title:
            const Text("Voter Login"),

        backgroundColor:
            Colors.green,
      ),

      body: Padding(

        padding:
            const EdgeInsets.all(25),

        child: Column(

          mainAxisAlignment:
              MainAxisAlignment.center,

          children: [

            const Icon(

              Icons.person,

              size: 120,

              color: Colors.green,
            ),

            const SizedBox(height: 40),

            TextField(

              controller:
                  voterIdController,

              style: const TextStyle(
                color: Colors.white,
              ),

              decoration: InputDecoration(

                hintText:
                    "Enter Voter ID",

                hintStyle:
                    const TextStyle(
                  color: Colors.white70,
                ),

                prefixIcon:
                    const Icon(
                  Icons.badge,
                ),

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

            const SizedBox(height: 40),

            SizedBox(

              width: double.infinity,

              height: 60,

              child: ElevatedButton(

                style:
                    ElevatedButton.styleFrom(

                  backgroundColor:
                      Colors.green,
                ),

                onPressed:
                    loginVoter,

                child: const Text(

                  "LOGIN & VOTE",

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