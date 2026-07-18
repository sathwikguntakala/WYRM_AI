import 'dart:convert';

import 'package:dio/dio.dart';

import '../constants/web_constants.dart';

class WebSearchService {
  WebSearchService._();

  static final Dio _dio = Dio(
    BaseOptions(
      baseUrl: "https://google.serper.dev",
      headers: {
        "X-API-KEY": WebConstants.serperApiKey,
        "Content-Type": "application/json",
      },
    ),
  );

  static Future<String?> search(String query) async {
    try {
      final response = await _dio.post(
        "/search",
        data: jsonEncode({"q": query}),
      );

      if (response.statusCode != 200) return null;

      final data = response.data;

      final buffer = StringBuffer();

      if (data["answerBox"] != null) {
        final answer =
            data["answerBox"]["answer"] ?? data["answerBox"]["snippet"];

        if (answer != null) {
          buffer.writeln(answer);
          buffer.writeln();
        }
      }

      if (data["organic"] != null) {
        for (final item in (data["organic"] as List).take(5)) {
          buffer.writeln(item["title"]);

          if (item["snippet"] != null) {
            buffer.writeln(item["snippet"]);
          }

          buffer.writeln();
        }
      }

      return buffer.toString().trim();
    } catch (_) {
      return null;
    }
  }
}
