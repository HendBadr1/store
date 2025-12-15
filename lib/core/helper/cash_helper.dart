import 'package:shared_preferences/shared_preferences.dart';

class Cash {
  static SharedPreferences? shared;

  static init() async {
    shared = await SharedPreferences.getInstance();
  }

  static SaveData({required String key, required String value}) {
    return shared?.setString(key, value);
  }

  static getDta({required key}) {
    return shared?.getString(key);
  }

  static deleteData({required key}) {
    return shared?.remove(key);
  }
}
