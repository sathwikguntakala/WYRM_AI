import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferencesService {
  SharedPreferencesService._();

  static const String conversationsKey = "wyrm_conversations";

  static Future<void> saveConversations(String json) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(conversationsKey, json);
  }

  static Future<String?> loadConversations() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(conversationsKey);
  }

  static Future<void> clearConversations() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(conversationsKey);
  }
}
