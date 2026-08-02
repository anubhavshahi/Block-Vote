import 'package:flutter/material.dart';

import '../services/storage_service.dart';

class BlockchainScreen extends StatefulWidget {
  const BlockchainScreen({super.key});

  @override
  State<BlockchainScreen> createState() =>
      _BlockchainScreenState();
}

class _BlockchainScreenState
    extends State<BlockchainScreen> {

  List blockchain = [];

  @override
  void initState() {
    super.initState();

    loadBlockchain();
  }

  void loadBlockchain() {

    blockchain =
        StorageService.getBlockchain();

    setState(() {});
  }

  Widget buildBlock(Map block) {

    return Container(

      margin: const EdgeInsets.only(
        bottom: 20,
      ),

      padding: const EdgeInsets.all(20),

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

            "Block #${block["index"]}",

            style: const TextStyle(

              color: Colors.greenAccent,

              fontSize: 24,

              fontWeight:
              FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          Text(

            "Candidate: ${block["candidate"]}",

            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
            ),
          ),

          const SizedBox(height: 8),

          Text(

            "Party: ${block["party"]}",

            style: const TextStyle(
              color: Colors.white70,
              fontSize: 18,
            ),
          ),

          const SizedBox(height: 8),

          Text(

            "Timestamp:\n${block["timestamp"]}",

            style: const TextStyle(
              color: Colors.white70,
              fontSize: 16,
            ),
          ),

          const SizedBox(height: 12),

          Text(

            "Previous Hash:\n${block["previousHash"]}",

            style: const TextStyle(
              color: Colors.orangeAccent,
              fontSize: 14,
            ),
          ),

          const SizedBox(height: 12),

          Text(

            "Hash:\n${block["hash"]}",

            style: const TextStyle(
              color: Colors.greenAccent,
              fontSize: 14,
            ),
          ),
        ],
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
          "Blockchain Ledger",
        ),

        backgroundColor:
        Colors.deepPurple,
      ),

      body: blockchain.isEmpty

          ? const Center(

        child: Text(

          "No Blockchain Transactions",

          style: TextStyle(

            color: Colors.white,

            fontSize: 22,
          ),
        ),
      )

          : ListView.builder(

        padding:
        const EdgeInsets.all(20),

        itemCount:
        blockchain.length,

        itemBuilder: (context, index) {

          return buildBlock(
            blockchain[index],
          );
        },
      ),
    );
  }
}