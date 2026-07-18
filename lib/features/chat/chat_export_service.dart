import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import 'chat_model.dart';

class ChatExportService {
  ChatExportService._();

  static Future<File> exportTxt(List<ChatMessage> messages) async {
    final directory = await getApplicationDocumentsDirectory();

    final file = File(
      "${directory.path}/WYRM_Chat_${DateTime.now().millisecondsSinceEpoch}.txt",
    );

    final buffer = StringBuffer();

    buffer.writeln("WYRM AI Conversation");
    buffer.writeln("Generated: ${DateTime.now()}");
    buffer.writeln("==============================================");
    buffer.writeln();

    for (final message in messages) {
      buffer.writeln(message.isUser ? "You" : "WYRM AI");
      buffer.writeln("--------------------------------");
      buffer.writeln(message.text);
      buffer.writeln();
    }

    await file.writeAsString(buffer.toString());

    return file;
  }

  static Future<void> shareChat(List<ChatMessage> messages) async {
    final file = await exportTxt(messages);

    await SharePlus.instance.share(
      ShareParams(files: [XFile(file.path)], text: "Shared from WYRM AI"),
    );
  }
}
