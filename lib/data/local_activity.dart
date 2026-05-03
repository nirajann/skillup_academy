import 'package:shared_preferences/shared_preferences.dart';

class LocalActivity {
  static const String key = 'activity_notifications';

  static Future<void> add(String message) async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(key) ?? [];

    list.insert(0, message);

    await prefs.setStringList(key, list.take(20).toList());
  }

  static Future<List<String>> getAll() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(key) ?? [];
  }

  static Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(key);
  }
}