import 'package:hive_flutter/hive_flutter.dart';

import '../models/voter_model.dart';
import '../models/party_model.dart';
import '../models/block_model.dart';

class StorageService {

  static final box = Hive.box('blockvote');

  // =========================
  // INITIALIZE HIVE
  // =========================

  static Future<void> initializeHive() async {

    await Hive.initFlutter();

    await Hive.openBox(
      'blockvote',
    );
  }

  // =========================
  // VOTERS
  // =========================

  static Future<bool> saveVoter(
    VoterModel voter,
  ) async {

    List voters = box.get(
      "voters",
      defaultValue: [],
    );

    // CHECK DUPLICATE VOTER ID

    bool voterExists =
        voters.any((v) {

      return v["voterId"] ==
          voter.voterId;
    });

    if (voterExists) {

      return false;
    }

    // CHECK DUPLICATE AADHAAR

    bool aadhaarExists =
        voters.any((v) {

      return v["aadhaar"] ==
          voter.aadhaar;
    });

    if (aadhaarExists) {

      return false;
    }

    voters.add(
      voter.toMap(),
    );

    await box.put(
      "voters",
      voters,
    );

    return true;
  }

  static List getAllVoters() {

    return box.get(
      "voters",
      defaultValue: [],
    );
  }

  static bool voterExists(
    String voterId,
  ) {

    List voters = box.get(
      "voters",
      defaultValue: [],
    );

    return voters.any((v) {

      return v["voterId"] ==
          voterId;
    });
  }

  // =========================
  // PARTIES
  // =========================

  static Future<void> saveParty(
    PartyModel party,
  ) async {

    List parties = box.get(
      "parties",
      defaultValue: [],
    );

    parties.add(
      party.toMap(),
    );

    await box.put(
      "parties",
      parties,
    );
  }

  static List getAllParties() {

    return box.get(
      "parties",
      defaultValue: [],
    );
  }

  static Future<void> updateParties(
    List parties,
  ) async {

    await box.put(
      "parties",
      parties,
    );
  }

  // =========================
  // TOTAL VOTES
  // =========================

  static int getTotalVotes() {

    return box.get(
      "totalVotes",
      defaultValue: 0,
    );
  }

  static Future<void> saveTotalVotes(
    int votes,
  ) async {

    await box.put(
      "totalVotes",
      votes,
    );
  }

  // =========================
  // ALREADY VOTED
  // =========================

  static bool hasAlreadyVoted(
    String voterId,
  ) {

    List votedUsers = box.get(
      "votedUsers",
      defaultValue: [],
    );

    return votedUsers.contains(
      voterId,
    );
  }

  static Future<void> setAlreadyVoted(
    String voterId,
  ) async {

    List votedUsers = box.get(
      "votedUsers",
      defaultValue: [],
    );

    if (!votedUsers.contains(voterId)) {

      votedUsers.add(
        voterId,
      );

      await box.put(
        "votedUsers",
        votedUsers,
      );
    }
  }

  // =========================
  // DEVICE LOCK
  // =========================

  static Future<void> saveDeviceVote(
    String deviceId,
  ) async {

    List devices = box.get(
      "votedDevices",
      defaultValue: [],
    );

    if (!devices.contains(deviceId)) {

      devices.add(
        deviceId,
      );

      await box.put(
        "votedDevices",
        devices,
      );
    }
  }

  static bool hasDeviceAlreadyVoted(
    String deviceId,
  ) {

    List devices = box.get(
      "votedDevices",
      defaultValue: [],
    );

    return devices.contains(
      deviceId,
    );
  }

  // =========================
  // CANDIDATE VOTES
  // =========================

  static int getCandidateVotes(
    String candidateName,
  ) {

    Map votes = box.get(
      "candidateVotes",
      defaultValue: {},
    );

    return votes[candidateName] ?? 0;
  }

  static Future<void> saveCandidateVotes(
    String candidateName,
    int votes,
  ) async {

    Map allVotes = box.get(
      "candidateVotes",
      defaultValue: {},
    );

    allVotes[candidateName] = votes;

    await box.put(
      "candidateVotes",
      allVotes,
    );
  }

  // =========================
  // BLOCKCHAIN
  // =========================

  static Future<void> saveBlock(
    BlockModel block,
  ) async {

    List blockchain = box.get(
      "blockchain",
      defaultValue: [],
    );

    blockchain.add(
      block.toMap(),
    );

    await box.put(
      "blockchain",
      blockchain,
    );
  }

  static List getBlockchain() {

    return box.get(
      "blockchain",
      defaultValue: [],
    );
  }

  // =========================
  // LOGIN SESSION
  // =========================

  static Future<void> saveLoginSession(
    String voterId,
  ) async {

    await box.put(
      "loggedInUser",
      voterId,
    );
  }

  static String getLoggedInUser() {

    return box.get(
      "loggedInUser",
      defaultValue: "",
    );
  }

  static String? getLoginSession() {

    return box.get(
      "loggedInUser",
    );
  }

  static Future<void> logout() async {

    await box.delete(
      "loggedInUser",
    );
  }

  // =========================
  // RESET
  // =========================

  static Future<void> resetElection() async {

    await box.put(
      "parties",
      [],
    );

    await box.put(
      "voters",
      [],
    );

    await box.put(
      "candidateVotes",
      {},
    );

    await box.put(
      "votedUsers",
      [],
    );

    await box.put(
      "votedDevices",
      [],
    );

    await box.put(
      "totalVotes",
      0,
    );

    await box.put(
      "blockchain",
      [],
    );

    await box.delete(
      "loggedInUser",
    );
  }
}