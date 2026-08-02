import 'dart:convert';

import 'package:crypto/crypto.dart';

class HashService {

  static String generateHash(
    String data,
  ) {

    return sha256
        .convert(
          utf8.encode(data),
        )
        .toString();
  }

  static String generateTransactionId() {

    String raw = DateTime.now()
        .millisecondsSinceEpoch
        .toString();

    return sha256
        .convert(
          utf8.encode(raw),
        )
        .toString()
        .substring(0, 16);
  }
}