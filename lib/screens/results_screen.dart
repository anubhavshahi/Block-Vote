import 'package:flutter/material.dart';

import '../services/storage_service.dart';

class ResultsScreen extends StatefulWidget {
  const ResultsScreen({super.key});

  @override
  State<ResultsScreen> createState() =>
      _ResultsScreenState();
}

class _ResultsScreenState
    extends State<ResultsScreen> {

  List parties = [];

  @override
  void initState() {
    super.initState();

    loadResults();
  }

  void loadResults() {

    parties =
        StorageService.getAllParties();

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
      const Color(0xFF081428),

      appBar: AppBar(

        title: const Text(
          "Election Results",
        ),

        backgroundColor:
        Colors.deepPurple,
      ),

      body: parties.isEmpty

          ? const Center(

        child: Text(

          "No Results Yet",

          style: TextStyle(

            color: Colors.white,

            fontSize: 24,
          ),
        ),
      )

          : ListView.builder(

        padding:
        const EdgeInsets.all(20),

        itemCount: parties.length,

        itemBuilder: (context, index) {

          final party = parties[index];

          return Container(

            margin: const EdgeInsets.only(
              bottom: 20,
            ),

            padding:
            const EdgeInsets.all(20),

            decoration: BoxDecoration(

              color: Colors.white10,

              borderRadius:
              BorderRadius.circular(20),
            ),

            child: Column(

              crossAxisAlignment:
              CrossAxisAlignment.start,

              children: [

                Text(

                  party["candidateName"],

                  style: const TextStyle(

                    color: Colors.white,

                    fontSize: 24,

                    fontWeight:
                    FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                Text(

                  "Party: ${party["partyName"]}",

                  style: const TextStyle(

                    color: Colors.white70,

                    fontSize: 18,
                  ),
                ),

                const SizedBox(height: 10),

                Text(

                  "Votes: ${party["votes"]}",

                  style: const TextStyle(

                    color: Colors.greenAccent,

                    fontSize: 24,

                    fontWeight:
                    FontWeight.bold,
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