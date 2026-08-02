import 'package:shared_preferences/shared_preferences.dart';

class SessionService {

  static Future<void> saveLogin({

    required String role,
    required String voterId,

  }) async {

    final prefs =
        await SharedPreferences.getInstance();

    await prefs.setBool(
      "loggedIn",
      true,
    );

    await prefs.setString(
      "role",
      role,
    );

    await prefs.setString(
      "voterId",
      voterId,
    );
  }

  static Future<bool> isLoggedIn() async {

    final prefs =
        await SharedPreferences.getInstance();

    return prefs.getBool(
          "loggedIn",
        ) ??
        false;
  }

  static Future<String> getRole() async {

    final prefs =
        await SharedPreferences.getInstance();

    return prefs.getString(
          "role",
        ) ??
        "";
  }

  static Future<String> getVoterId() async {

    final prefs =
        await SharedPreferences.getInstance();

    return prefs.getString(
          "voterId",
        ) ??
        "";
  }

  static Future<void> logout() async {

    final prefs =
        await SharedPreferences.getInstance();

    await prefs.clear();
  }
}