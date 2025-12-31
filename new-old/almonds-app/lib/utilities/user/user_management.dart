import 'package:shared_preferences/shared_preferences.dart';

class UserManagement {
  static Future<void> setId(String id) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setString("id", id);
  }

  static Future<String?> getId() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? userId = prefs.getString("id");
    return userId;
  }
}
