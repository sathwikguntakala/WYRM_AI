import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import 'history_model.dart';

class HistoryService {
  static const _key = "chat_history";

  static Future<void> save(List<ChatHistory> chats) async {
    final prefs = await SharedPreferences.getInstance();

    final data = chats.map((e) => jsonEncode(e.toJson())).toList();

    await prefs.setStringList(_key, data);
  }

  static Future<List<ChatHistory>> load() async {
    final prefs = await SharedPreferences.getInstance();

    final data = prefs.getStringList(_key);

    if (data == null) return [];

    return data.map((e) => ChatHistory.fromJson(jsonDecode(e))).toList();
  }
}
