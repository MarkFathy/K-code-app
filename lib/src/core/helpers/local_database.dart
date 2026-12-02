import 'package:shared_preferences/shared_preferences.dart';

class AppPreferences {

  static SharedPreferences? _prefs;

  static Future<SharedPreferences> get _instance async {
    _prefs ??= await SharedPreferences.getInstance();
    return _prefs!;
  }

  static Future<void> saveIntData({required String stepKey , required int data}) async {
    final prefs = await _instance;
    await prefs.setInt(stepKey, data);
  }

  static Future<int> getIntData({required String stepKey}) async {
    final prefs = await _instance;
    return prefs.getInt(stepKey) ?? 0;
  }

  static Future<void> clearData({required String key}) async {
    final prefs = await _instance;
    await prefs.remove(key);
  }

  /// clear all
  static Future<void> clearAll() async {
    final prefs = await _instance;
    await prefs.clear();
  }
}
