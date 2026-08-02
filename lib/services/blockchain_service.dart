import 'dart:convert';

import 'package:crypto/crypto.dart';

import '../services/storage_service.dart';

class BlockchainService {

  static bool validateBlockchain() {

    List blockchain =
        StorageService.getBlockchain();

    if (blockchain.isEmpty) {

      return true;
    }

    for (int i = 1;
        i < blockchain.length;
        i++) {

      final currentBlock =
          blockchain[i];

      final previousBlock =
          blockchain[i - 1];

      // =========================
      // CHECK PREVIOUS HASH
      // =========================

      if (currentBlock["previousHash"] !=
          previousBlock["hash"]) {

        return false;
      }

      // =========================
      // REGENERATE HASH
      // =========================

      String rawData =

          "${currentBlock["candidate"]}"
          "${currentBlock["party"]}"
          "${currentBlock["timestamp"]}"
          "${currentBlock["previousHash"]}";

      String recalculatedHash =
          sha256
              .convert(
                utf8.encode(rawData),
              )
              .toString();

      // =========================
      // CHECK HASH MATCH
      // =========================

      if (currentBlock["hash"] !=
          recalculatedHash) {

        return false;
      }
    }

    return true;
  }
}