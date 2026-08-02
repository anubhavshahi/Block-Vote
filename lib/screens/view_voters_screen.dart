import 'package:flutter/material.dart';

import '../services/storage_service.dart';

class ViewVotersScreen extends StatefulWidget {
  const ViewVotersScreen({super.key});

  @override
  State<ViewVotersScreen> createState() =>
      _ViewVotersScreenState();
}

class _ViewVotersScreenState
    extends State<ViewVotersScreen> {

  List voters = [];

  @override
  void initState() {
    super.initState();

    loadVoters();
  }

  void loadVoters() {

    voters = StorageService.getAllVoters();

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: const Color(0xFF081428),

      appBar: AppBar(
        title: const Text("Registered Voters"),
        backgroundColor: Colors.deepPurple,
      ),

      body: voters.isEmpty

          ? const Center(

        child: Text(
          "No Voters Registered",
          style: TextStyle(
            color: Colors.white,
            fontSize: 22,
          ),
        ),
      )

          : ListView.builder(

        padding: const EdgeInsets.all(20),

        itemCount: voters.length,

        itemBuilder: (context, index) {

          final voter = voters[index];

          return Container(

            margin: const EdgeInsets.only(bottom: 20),
            padding: const EdgeInsets.all(20),

            decoration: BoxDecoration(
              color: Colors.white10,
              borderRadius: BorderRadius.circular(20),
            ),

            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,

              children: [

                Text(
                  voter["name"],
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                Text(
                  "Voter ID: ${voter["voterId"]}",
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 18,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  "Aadhaar: ${voter["aadhaar"]}",
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 18,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  "Address: ${voter["address"]}",
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 18,
                  ),
                ),

              ],
            ),
          );
        },
      ),
    );
  }
}