import 'package:shared_preferences/shared_preferences.dart';

class SharedPref {
  static const authToken = "AUTH_TOKEN";
  static const email = "EMAIL";
  static const password = "PASSWORD";

  static Future<void> setString(String key, String value) async {
    SharedPreferences myPrefs = await SharedPreferences.getInstance();
    myPrefs.setString(key, value);
  }

  static Future<String?> getString(String key) async {
    SharedPreferences myPrefs = await SharedPreferences.getInstance();
    return myPrefs.getString(key);
  }
}
