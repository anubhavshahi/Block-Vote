import 'package:flutter/material.dart';

import '../services/blockchain_service.dart';
import '../services/storage_service.dart';

class BlockchainStatusScreen
    extends StatelessWidget {

  const BlockchainStatusScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {

    bool isValid =
        BlockchainService
            .validateBlockchain();

    List blockchain =
        StorageService.getBlockchain();

    int totalBlocks =
        blockchain.length;

    String latestTransaction =
        "No Transactions";

    if (blockchain.isNotEmpty) {

      latestTransaction =
          blockchain.last[
              "transactionId"];
    }

    return Scaffold(

      backgroundColor:
          const Color(0xFF081428),

      appBar: AppBar(

        title: const Text(
          "Blockchain Security",
        ),

        backgroundColor:
            Colors.deepPurple,
      ),

      body: Padding(

        padding:
            const EdgeInsets.all(20),

        child: Column(

          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [

            Container(

              width: double.infinity,

              padding:
                  const EdgeInsets.all(
                20,
              ),

              decoration: BoxDecoration(

                color: isValid
                    ? Colors.green
                    : Colors.red,

                borderRadius:
                    BorderRadius.circular(
                  20,
                ),
              ),

              child: Column(

                children: [

                  Icon(

                    isValid
                        ? Icons.verified
                        : Icons.warning,

                    size: 80,

                    color: Colors.white,
                  ),

                  const SizedBox(
                    height: 15,
                  ),

                  Text(

                    isValid

                        ? "BLOCKCHAIN SECURE"

                        : "BLOCKCHAIN TAMPERED",

                    textAlign:
                        TextAlign.center,

                    style:
                        const TextStyle(

                      color: Colors.white,

                      fontSize: 28,

                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            buildInfoCard(
              title: "Total Blocks",
              value:
                  totalBlocks.toString(),
              icon: Icons.layers,
            ),

            buildInfoCard(
              title: "Latest Transaction",
              value: latestTransaction,
              icon: Icons.receipt_long,
            ),

            buildInfoCard(
              title: "Blockchain Status",
              value: isValid
                  ? "Verified"
                  : "Corrupted",
              icon: Icons.security,
            ),
          ],
        ),
      ),
    );
  }

  Widget buildInfoCard({

    required String title,

    required String value,

    required IconData icon,

  }) {

    return Container(

      margin:
          const EdgeInsets.only(
        bottom: 20,
      ),

      padding:
          const EdgeInsets.all(20),

      decoration: BoxDecoration(

        color: Colors.white10,

        borderRadius:
            BorderRadius.circular(20),
      ),

      child: Row(

        children: [

          CircleAvatar(

            radius: 30,

            backgroundColor:
                Colors.deepPurple,

            child: Icon(
              icon,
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

                  title,

                  style:
                      const TextStyle(

                    color:
                        Colors.white70,

                    fontSize: 16,
                  ),
                ),

                const SizedBox(
                  height: 5,
                ),

                Text(

                  value,

                  style:
                      const TextStyle(

                    color: Colors.white,

                    fontSize: 20,

                    fontWeight:
                        FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}