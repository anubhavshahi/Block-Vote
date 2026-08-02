class BlockModel {

  final int index;

  final String candidate;

  final String party;

  final String timestamp;

  final String previousHash;

  final String hash;

  final String transactionId;

  BlockModel({

    required this.index,

    required this.candidate,

    required this.party,

    required this.timestamp,

    required this.previousHash,

    required this.hash,

    required this.transactionId,

  });

  Map<String, dynamic> toMap() {

    return {

      "index": index,

      "candidate": candidate,

      "party": party,

      "timestamp": timestamp,

      "previousHash": previousHash,

      "hash": hash,

      "transactionId": transactionId,

    };
  }

  factory BlockModel.fromMap(
    Map map,
  ) {

    return BlockModel(

      index: map["index"],

      candidate: map["candidate"],

      party: map["party"],

      timestamp: map["timestamp"],

      previousHash: map["previousHash"],

      hash: map["hash"],

      transactionId:
          map["transactionId"],

    );
  }
}