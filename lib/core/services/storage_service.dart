import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  StorageService._();

  static Future<void> saveJsonList(
    String key,
    List<Map<String, dynamic>> data,
  ) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(key, jsonEncode(data));
  }

  static Future<List<dynamic>> getJsonList(String key) async {
    final prefs = await SharedPreferences.getInstance();

    final value = prefs.getString(key);

    if (value == null || value.isEmpty) {
      return [];
    }

    return jsonDecode(value);
  }

  static Future<void> clear(String key) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.remove(key);
  }

  static Future<void> clearAll() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.clear();
  }
}
