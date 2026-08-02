class VoterModel {

  final String name;

  final String voterId;

  final String aadhaar;

  final String address;

  final String imagePath;

  VoterModel({

    required this.name,

    required this.voterId,

    required this.aadhaar,

    required this.address,

    required this.imagePath,
  });

  Map<String, dynamic> toMap() {

    return {

      "name": name,

      "voterId": voterId,

      "aadhaar": aadhaar,

      "address": address,

      "imagePath": imagePath,
    };
  }

  factory VoterModel.fromMap(
    Map map,
  ) {

    return VoterModel(

      name: map["name"],

      voterId: map["voterId"],

      aadhaar: map["aadhaar"],

      address: map["address"],

      imagePath:
          map["imagePath"] ?? "",
    );
  }
}