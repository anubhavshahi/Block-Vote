class PartyModel {

  final String partyName;
  final String candidateName;
  final String symbol;

  int votes;

  PartyModel({

    required this.partyName,
    required this.candidateName,
    required this.symbol,
    required this.votes,

  });

  Map<String, dynamic> toMap() {

    return {

      "partyName": partyName,
      "candidateName": candidateName,
      "symbol": symbol,
      "votes": votes,

    };
  }

  factory PartyModel.fromMap(Map map) {

    return PartyModel(

      partyName: map["partyName"],
      candidateName: map["candidateName"],
      symbol: map["symbol"],
      votes: map["votes"],

    );
  }
}