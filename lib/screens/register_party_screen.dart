import 'package:flutter/material.dart';

import '../models/party_model.dart';
import '../services/storage_service.dart';

class RegisterPartyScreen extends StatefulWidget {
  const RegisterPartyScreen({super.key});

  @override
  State<RegisterPartyScreen> createState() =>
      _RegisterPartyScreenState();
}

class _RegisterPartyScreenState
    extends State<RegisterPartyScreen> {

  final partyController =
  TextEditingController();

  final candidateController =
  TextEditingController();

  final symbolController =
  TextEditingController();

  Future<void> saveParty() async {

    if (
    partyController.text.isEmpty ||
        candidateController.text.isEmpty ||
        symbolController.text.isEmpty
    ) {

      ScaffoldMessenger.of(context).showSnackBar(

        const SnackBar(
          content: Text(
            "Fill all fields",
          ),
        ),
      );

      return;
    }

    PartyModel party = PartyModel(

      partyName: partyController.text,
      candidateName:
      candidateController.text,
      symbol: symbolController.text,
      votes: 0,

    );

    await StorageService.saveParty(party);

if (!mounted) return;

ScaffoldMessenger.of(context).showSnackBar(

      const SnackBar(
        content: Text(
          "Party Registered Successfully",
        ),
      ),
    );

    partyController.clear();
    candidateController.clear();
    symbolController.clear();
  }

  Widget buildField({

    required String hint,
    required TextEditingController controller,

  }) {

    return Padding(

      padding: const EdgeInsets.only(
        bottom: 20,
      ),

      child: TextField(

        controller: controller,

        style: const TextStyle(
          color: Colors.white,
        ),

        decoration: InputDecoration(

          hintText: hint,

          hintStyle: const TextStyle(
            color: Colors.white54,
          ),

          filled: true,

          fillColor: Colors.white10,

          border: OutlineInputBorder(

            borderRadius:
            BorderRadius.circular(15),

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

        title: const Text(
          "Register Party",
        ),

        backgroundColor:
        Colors.deepPurple,
      ),

      body: Padding(

        padding: const EdgeInsets.all(20),

        child: Column(

          children: [

            buildField(
              hint: "Party Name",
              controller: partyController,
            ),

            buildField(
              hint: "Candidate Name",
              controller:
              candidateController,
            ),

            buildField(
              hint: "Party Symbol",
              controller: symbolController,
            ),

            const SizedBox(height: 20),

            SizedBox(

              width: double.infinity,

              height: 55,

              child: ElevatedButton(

                style: ElevatedButton.styleFrom(
                  backgroundColor:
                  Colors.deepPurple,
                ),

                onPressed: saveParty,

                child: const Text(

                  "REGISTER PARTY",

                  style: TextStyle(
                    fontSize: 18,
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