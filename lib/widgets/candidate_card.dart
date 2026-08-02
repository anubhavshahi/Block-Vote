import 'package:flutter/material.dart';

import '../services/storage_service.dart';
import '../models/block_model.dart';

class CandidateCard extends StatefulWidget {

  final int index;

  final String voterId;

  final String candidate;

  final String party;

  final VoidCallback onVote;

  const CandidateCard({
    super.key,
    required this.index,
    required this.voterId,
    required this.candidate,
    required this.party,
    required this.onVote,
  });

  @override
  State<CandidateCard> createState() =>
      _CandidateCardState();
}

class _CandidateCardState
    extends State<CandidateCard> {

  int voteCount = 0;

  @override
  void initState() {
    super.initState();

    loadVotes();
  }

  void loadVotes() {

    voteCount =
        StorageService.getCandidateVotes(
      widget.candidate,
    );

    setState(() {});
  }

  Future<void> submitVote() async {

    bool alreadyVoted =
        StorageService.hasAlreadyVoted(
      widget.voterId,
    );

    if (alreadyVoted) {

      showDialog(
        context: context,

        builder: (context) {

          return AlertDialog(

            title: const Text(
              "Already Voted",
            ),

            content: const Text(
              "This voter has already casted vote.",
            ),

            actions: [

              TextButton(

                onPressed: () {

                  Navigator.pop(context);
                },

                child: const Text(
                  "OK",
                ),
              ),
            ],
          );
        },
      );

      return;
    }

    voteCount++;

    await StorageService.saveCandidateVotes(
      widget.candidate,
      voteCount,
    );

    await StorageService.setAlreadyVoted(
      widget.voterId,
    );

    List blockchain =
        StorageService.getBlockchain();

    String previousHash = "GENESIS";

    if (blockchain.isNotEmpty) {

      previousHash =
          blockchain.last["hash"];
    }

    String timestamp =
        DateTime.now().toString();

    String hash =
        DateTime.now()
            .millisecondsSinceEpoch
            .toString();

    BlockModel block = BlockModel(

      index: blockchain.length,

      candidate: widget.candidate,

      party: widget.party,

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

    widget.onVote();

    setState(() {});

    showDialog(
      context: context,

      builder: (context) {

        return AlertDialog(

          title: const Text(
            "Vote Successful",
          ),

          content: Text(
            "Vote added for ${widget.candidate}",
          ),

          actions: [

            TextButton(

              onPressed: () {

                Navigator.pop(context);
              },

              child: const Text(
                "OK",
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {

    bool alreadyVoted =
        StorageService.hasAlreadyVoted(
      widget.voterId,
    );

    return Container(

      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(

        color: Colors.white10,

        borderRadius:
            BorderRadius.circular(20),
      ),

      child: Column(

        children: [

          Row(

            children: [

              const CircleAvatar(

                radius: 35,

                backgroundColor:
                    Colors.deepPurple,

                child: Icon(
                  Icons.person,
                  size: 35,
                  color: Colors.white,
                ),
              ),

              const SizedBox(width: 20),

              Expanded(

                child: Column(

                  crossAxisAlignment:
                      CrossAxisAlignment.start,

                  children: [

                    Text(

                      widget.candidate,

                      style: const TextStyle(

                        fontSize: 22,

                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 5),

                    Text(

                      widget.party,

                      style: const TextStyle(

                        color: Colors.white70,

                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          Row(

            mainAxisAlignment:
                MainAxisAlignment.spaceBetween,

            children: [

              Text(

                "Votes: $voteCount",

                style: const TextStyle(

                  fontSize: 18,

                  color: Colors.greenAccent,

                  fontWeight:
                      FontWeight.bold,
                ),
              ),

              ElevatedButton(

                style:
                    ElevatedButton.styleFrom(

                  backgroundColor:
                      Colors.deepPurple,
                ),

                onPressed:
                    alreadyVoted
                        ? null
                        : submitVote,

                child: Text(

                  alreadyVoted
                      ? "VOTED"
                      : "VOTE",
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}