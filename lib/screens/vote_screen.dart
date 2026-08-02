import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:crypto/crypto.dart';

import '../models/block_model.dart';
import '../services/storage_service.dart';
import '../services/device_service.dart';

class VoteScreen extends StatefulWidget {

  final String voterId;

  const VoteScreen({
    super.key,
    required this.voterId,
  });

  @override
  State<VoteScreen> createState() =>
      _VoteScreenState();
}

class _VoteScreenState
    extends State<VoteScreen> {

  List parties = [];

  @override
  void initState() {
    super.initState();

    loadParties();
  }

  void loadParties() {

    parties =
        StorageService.getAllParties();

    setState(() {});
  }

  Future<void> castVote(int index) async {

    // =========================
    // DEVICE SECURITY
    // =========================

    String deviceId =
        await DeviceService.getDeviceId();

    bool deviceAlreadyVoted =
        StorageService.hasDeviceAlreadyVoted(
      deviceId,
    );

    if (deviceAlreadyVoted) {

      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(

        const SnackBar(
          backgroundColor: Colors.red,
          content: Text(
            "This device has already voted",
          ),
        ),
      );

      return;
    }

    // =========================
    // USER SECURITY
    // =========================

    bool alreadyVoted =
        StorageService.hasAlreadyVoted(
      widget.voterId,
    );

    if (alreadyVoted) {

      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(

        const SnackBar(
          backgroundColor: Colors.red,
          content: Text(
            "You have already voted",
          ),
        ),
      );

      return;
    }

    // =========================
    // UPDATE PARTY VOTES
    // =========================

    parties[index]["votes"]++;

    await StorageService.updateParties(
      parties,
    );

    // =========================
    // UPDATE TOTAL VOTES
    // =========================

    int totalVotes =
        StorageService.getTotalVotes();

    totalVotes++;

    await StorageService.saveTotalVotes(
      totalVotes,
    );

    // =========================
    // SAVE USER VOTE LOCK
    // =========================

    await StorageService.setAlreadyVoted(
      widget.voterId,
    );

    // =========================
    // SAVE DEVICE LOCK
    // =========================

    await StorageService.saveDeviceVote(
      deviceId,
    );

    // =========================
    // BLOCKCHAIN CREATION
    // =========================

    List blockchain =
        StorageService.getBlockchain();

    String previousHash = "GENESIS";

    if (blockchain.isNotEmpty) {

      previousHash =
          blockchain.last["hash"];
    }

    String timestamp =
        DateTime.now().toString();

    String rawData =

        "${parties[index]["candidateName"]}"
        "${parties[index]["partyName"]}"
        "$timestamp"
        "$previousHash";

    String hash = sha256
        .convert(
      utf8.encode(rawData),
    )
        .toString();

    BlockModel block = BlockModel(

      index: blockchain.length,

      candidate:
          parties[index]["candidateName"],

      party:
          parties[index]["partyName"],

      timestamp: timestamp,

      previousHash: previousHash,

      hash: hash,

      transactionId:
          "TXN${DateTime.now().millisecondsSinceEpoch}",
    );

    await StorageService.saveBlock(
      block,
    );

    if (!mounted) return;

    setState(() {});

    ScaffoldMessenger.of(context)
        .showSnackBar(

      SnackBar(

        backgroundColor:
            Colors.green,

        content: Text(
          "Vote Added To Blockchain\nHash: ${hash.substring(0, 12)}...",
        ),
      ),
    );
  }

  Widget buildPartyCard(
    Map party,
    int index,
  ) {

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

            party["candidateName"],

            style: const TextStyle(

              color: Colors.white,

              fontSize: 24,

              fontWeight:
                  FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          Text(

            party["partyName"],

            style: const TextStyle(

              color: Colors.white70,

              fontSize: 18,
            ),
          ),

          const SizedBox(height: 8),

          Text(

            "Symbol: ${party["symbol"]}",

            style: const TextStyle(

              color: Colors.white70,

              fontSize: 18,
            ),
          ),

          const SizedBox(height: 15),

          Text(

            "Votes: ${party["votes"]}",

            style: const TextStyle(

              color: Colors.greenAccent,

              fontSize: 22,

              fontWeight:
                  FontWeight.bold,
            ),
          ),

          const SizedBox(height: 15),

          SizedBox(

            width: double.infinity,

            height: 50,

            child: ElevatedButton(

              style:
                  ElevatedButton.styleFrom(

                backgroundColor:
                    Colors.deepPurple,
              ),

              onPressed: () {

                castVote(index);
              },

              child: const Text(

                "CAST VOTE",

                style: TextStyle(
                  fontSize: 18,
                ),
              ),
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
          "Cast Your Vote",
        ),

        backgroundColor:
            Colors.deepPurple,
      ),

      body: parties.isEmpty

          ? const Center(

              child: Text(

                "No Parties Registered",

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

              itemBuilder:
                  (context, index) {

                return buildPartyCard(
                  parties[index],
                  index,
                );
              },
            ),
    );
  }
}